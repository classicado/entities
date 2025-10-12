USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[StartBulkFileJob]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Starts populating job suppliers
-- =============================================
/*
DECLARE @BulkFileJobIDOutput int = 0,
		@TotalBulkFileCountOut int = 0
EXEC [dbo].[StartBulkFileJob] 
    @BulkFileJobID = 0, 
    @Trigger = 'SQL Manual Run',
	@BatchSize = 1,
    @BulkFileLimit = 500,
    @BulkType = 'daily',
    @Version  = 1,
    @Date =  '1900/01/01',
	@BulkFileJobIDOut = @BulkFileJobIDOutput output ,
	@TotalBulkFileCountOut = @TotalBulkFileCountOut output 
print @BulkFileJobIDOutput 
print  @TotalBulkFileCountOut

RECORDED PERFOMANCE : 
44  job id
1449 suppliers files
41 Seconds
*/
CREATE PROCEDURE [dbo].[StartBulkFileJob]
(
    @BulkFileJobID int = 0, 
    @Trigger varchar(30) = 'BulkFileService',
	@BatchSize int = 10,
    @BulkFileLimit int = 10,
    @BulkType varchar(30) = 'daily',
    @Version int = 1,
    @Date datetime =  '1900/01/01 10:59:10.080',  
	@BulkFileJobIDOut int Output,
	@TotalBulkFileCountOut int Output
)
AS
BEGIN 
	SET NOCOUNT ON; 
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    Declare @BulkFileJobIDOUTPUT int 
	Declare @TotalBulkFileCount int 
	Declare  @currentDate DateTime = getdate();



	IF( @BulkFileJobID <> 0)
		BEGIN 
			SET @BulkFileJobIDOut = @BulkFileJobID 
			SET @TotalBulkFileCountOut = (select top 1   TotalSuppliersCount  from bulkfileJob j where j.BulkFileJobID = @BulkFileJobID)
		END  
	ELSE 		 
		BEGIN 
		 
		 --Delete old records 30 cements
		DELETE From BulkFileSupplier WHERE BulkFileID in ( select BulkFileID from BulkFile where CreatedDate >  DATEADD(day, -30, GETDATE()) )
		/*
		 /* Truncate BulkFileSupplier and reset the indentity counter*/
		 Truncate TABLE BulkFileSupplier
	 
		 IF (select max(BulkFileSupplierID) from BulkFileSupplier) IS NOT NULL 
		 BEGIN
			DBCC CHECKIDENT ('[BulkFileSupplier]', RESEED, 0) 
		 END */



		/*------------- Come cleanup before anything   ------------ */
		IF OBJECT_ID('tempdb..#TempCSDBatchBulkJob') IS NOT NULL
				   DROP TABLE #TempCSDBatchBulkJob;
		IF OBJECT_ID('tempdb..#tempBulkFileTable') IS NOT NULL
				   DROP TABLE #tempBulkFileTable;

		EXEC [dbo].[AddUpdateBulkFileJob] 
		@BulkFileJobID  = @BulkFileJobID,
		@StartTime =  @currentDate,
		@EndTime  = null,
		@Trigger = @Trigger,
		@TotalSuppliersCount = 0,
		@BatchSize = @BatchSize,
		@Status = 'Running',
		@ErrorMessage = null,
		@CreatedDate = @currentDate,
		@BulkFileJobIDOut = @BulkFileJobIDOUTPUT output

	/* 
		print '-------------------------------------------------------'
		print @BulkFileJobIDOUTPUT
		print '------------------ Creating Bulk File JOB Record -------------------------------------'
	 */
		Create table #TempCSDBatchBulkJob
		( 
			[FileNumber] int
			,[FileName]  varchar(30)
			,[MasterSupplierIdentificationID] int
			,[SupplierNumber]   varchar(11)
			,[EditDate] datetime
			,[Version] int
			,[BulkType] varchar(30) 
			,[BulkFileJobID] int
		) 
 
		Declare  @PreviousdDayDate Date = null;  

		if ( @BulkType = 'daily' AND @Date = '1900/01/01' )
			BEGIN   
				SET @PreviousdDayDate = dateadd(DAY,-1,getdate()); 
				SET @Date =  getdate(); 
			end
		if ( @BulkType = 'full' AND @Date = '1900/01/01' ) OR ( @BulkType = 'monthly' AND @Date = '1900/01/01' )
			BEGIN     
				SET @Date =  getdate(); 
			end
		ELSE if( @BulkType = 'custom')
			BEGIN    
				SET @PreviousdDayDate = dateadd(DAY,-1,@Date);  
				SET @BulkType = 'daily'
			end

		DECLARE @previousMonthDate   date =  DATEADD(month, -1, GETDATE())  --DATEADD(month, -1, cast('2021-11-13' as date)) 
		DECLARE @firstDayOfMonthDate  date =  DATEADD(DAY, 1, EOMONTH(DATEADD(MONTH, -1, @previousMonthDate)))
		DECLARE @lastDayOfMonthDate   date =  DATEADD(DAY, -(DAY(DATEADD(MONTH, 1, @previousMonthDate))),DATEADD(MONTH, 1, @previousMonthDate))  
 
		  
		;WITH CTE AS
		(
			SELECT  msi.MasterSupplierIdentificationID,msi.SupplierNumber,msi.EditDate,FileNumber = ROW_NUMBER() OVER(ORDER BY msi.MasterSupplierIdentificationID)
			FROM MasterSupplierIdentification msi
			INNER JOIN SupplierBulkFileXMLLastWriteDatesV3 v3 with(nolock) on v3.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			 WHERE 
			    ( @BulkType = 'full')   -- Date does not matter
			 OR ( @BulkType = 'monthly' AND  ( cast( msi.EditDate as date) >=  @firstDayOfMonthDate AND  cast( msi.EditDate as date) <=  @lastDayOfMonthDate) )
			 OR ( @BulkType = 'daily' AND    ( cast( msi.EditDate as date) = @PreviousdDayDate )  AND ( msi.EditDate < v3.SupplierIdentification )) -- Only write supplier if they have been archived
		) 
 
		INSERT INTO #TempCSDBatchBulkJob  
		SELECT  (FileNumber-1)/@BulkFileLimit+1 as FileNumber,
			CONCAT( @BulkType,'_',Replace(CONVERT(char(10), @Date,126),'-','_'),'_', (FileNumber-1)/@BulkFileLimit+1) as [FileName],
			MasterSupplierIdentificationID,
			SupplierNumber,
			EditDate,
			@Version as [Version], 
			@BulkType as BulkType,
			@BulkFileJobIDOUTPUT as BulkFileJobID
		 
		FROM CTE  
	 
	   --UPDATE THE SUPPLIER COUNT 
		Declare  @TotalSuppliersCount int = (select count(*) as TotalSuppliersCount from #TempCSDBatchBulkJob)

		EXEC [dbo].[AddUpdateBulkFileJob] 
		@BulkFileJobID  = @BulkFileJobIDOUTPUT,
		@StartTime =  @currentDate,
		@EndTime  = null,
		@Trigger = @Trigger,
		@TotalSuppliersCount = @TotalSuppliersCount,
		@BatchSize = @BatchSize,
		@Status = 'Running',
		@ErrorMessage = null,
		@CreatedDate = @currentDate,
		@BulkFileJobIDOut = @BulkFileJobIDOUTPUT output
	 

		--CREATE BulkFile records. if multiple versions are given then we need to create entry for every version
		SET  @TotalBulkFileCount = (select max(FileNumber) as TotalSuppliersCount 
											from #TempCSDBatchBulkJob 
											where BulkFileJobID = @BulkFileJobIDOUTPUT
											group by BulkFileJobID )
		declare @BulkFileRowCnt int = 1; 

		 /*
		print '-------------------------------------------------------'
		print @TotalBulkFileCount
		print '------------------ Creating Bulk File Records-------------------'
		 */
 
		while @BulkFileRowCnt <= @TotalBulkFileCount
		begin 

			 --BEGIN TRANSACTION;
				declare @FileNameINPUT varchar(30)
				declare @FileNumberINPUT int
				declare @SupplierCountINPUT varchar(30) 
				declare @BulkFileIDOutput varchar(30) 
				Declare @BulkFileCurrentDate DateTime = getdate();


				Select @FileNameINPUT = [FileName],@FileNumberINPUT = FileNumber , @SupplierCountINPUT = count(*)    
				From #TempCSDBatchBulkJob 
				Where FileNumber = @BulkFileRowCnt AND BulkFileJobID = @BulkFileJobIDOUTPUT
	 			Group by [FileName] ,FileNumber

				EXEC dbo.AddUpdateBulkFile 
				@BulkFileID = 0,
				@FileName = @FileNameINPUT,
				@FileNumber = @FileNumberINPUT,
				@Version = @Version,
				@BulkType = @BulkType,
				@ReturnContacts = 0,
				@ReturnAddresses = 0,
				@ReturnBankAccounts = 0,
				@ReturnCommodities = 0,
				@XMLFileSize = null,
				@ZipFileSize = null,
				@IsFileCreated = 0,
				@IsFileMovedToDestination = 0,
				@IsArchived = 0,
				@SupplierCount = @SupplierCountINPUT,
				@WriteDuration = null,
				@CompressionDuration = null,
				@CreatedDate = @BulkFileCurrentDate,
				@EditDate = @BulkFileCurrentDate,
				@BulkFileJobID = @BulkFileJobIDOUTPUT,
				@BatchNumber = 0,
				@BulkFileIDOut = @BulkFileIDOutput output
	   
				/*
				print '-------------------------------------------------------'
				print @SupplierCountINPUT
				print '------------------ Creating Bulk File Supplier REcords-'
				*/ 
				INSERT INTO BulkFileSupplier( [BulkFileID], [MasterSupplierIdentificationID], [SupplierNumber], [SupplierEditDate])
				Select @BulkFileIDOutput as [BulkFileID] ,[MasterSupplierIdentificationID],[SupplierNumber],[EditDate]  as  [SupplierEditDate]  
				From #TempCSDBatchBulkJob 
				Where FileNumber = @BulkFileRowCnt  
		

				INSERT INTO BulkFileSupplierLog( [BulkFileSupplierID], [BulkFileID], [MasterSupplierIdentificationID], [SupplierNumber], [SupplierEditDate])
				Select SCOPE_IDENTITY(),@BulkFileIDOutput as [BulkFileID] ,[MasterSupplierIdentificationID],[SupplierNumber],[EditDate]  as  [SupplierEditDate]  
				From #TempCSDBatchBulkJob 
				Where FileNumber = @BulkFileRowCnt
					
			
				Select @BulkFileRowCnt = @BulkFileRowCnt + 1
			 --COMMIT TRANSACTION;
		end
	  
		------------------------------------  Calculate and update batch number of the supplier records--------------------------------------------------
 		;WITH CTE  AS (  
			select ROW_NUMBER() OVER (Order by (select 0)) AS RowNumber, 
			(case when convert(int, (ROW_NUMBER() OVER (Order by (select 0)) % @BatchSize))=0 then 0 else 1 end) + convert(int, (ROW_NUMBER() OVER (Order by (select 0)) /@BatchSize)) as BatchNumber,
				FileNumber ,BulkFileID
			from BulkFile 
			WHERE BulkFileJobID = @BulkFileJobIDOUTPUT
		)  
		select * into #tempBulkFileTable from CTE
  
		UPDATE
			BulkFile
		SET
			BulkFile.BatchNumber = #tempBulkFileTable.BatchNumber
		FROM BulkFile  
			INNER JOIN #tempBulkFileTable  ON BulkFile.BulkFileID = #tempBulkFileTable.BulkFileID 
		------------------------------------------------------------------------------------------------------------
	 
    
		IF OBJECT_ID('tempdb..#TempCSDBatchBulkJob') IS NOT NULL
				   DROP TABLE #TempCSDBatchBulkJob;
		IF OBJECT_ID('tempdb..#tempBulkFileTable') IS NOT NULL
				   DROP TABLE #tempBulkFileTable;

		SET @BulkFileJobIDOut = @BulkFileJobIDOUTPUT 
		SET @TotalBulkFileCountOut = @TotalBulkFileCount

		IF @TotalBulkFileCountOut IS NULL
		 BEGIN  
			 SET @TotalBulkFileCountOut = 0
		 END
	END
END
GO
