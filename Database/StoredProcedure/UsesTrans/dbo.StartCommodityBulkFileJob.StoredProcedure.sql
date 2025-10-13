USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[StartCommodityBulkFileJob]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: <28 Sepetemeber 2023>
-- Description:	<Fix the count of total bulk files>
-- =============================================
CREATE PROCEDURE [dbo].[StartCommodityBulkFileJob]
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
				SET @TotalBulkFileCountOut = (select top 1   TotalSuppliersCount  from [dbo].BulkCommodityFileJob j where j.[BulkCommodityFileJobID] = @BulkFileJobID)
			END  
		ELSE 		 
			BEGIN 		 
				 --Delete old records 30 cements
				DELETE From BulkCommodityFileSupplier WHERE BulkFileID in ( select BulkCommodityFileID from BulkCommodityFile where CreatedDate >  DATEADD(day, -30, GETDATE()) )
				


		/*------------- Come cleanup before anything   ------------ */
		IF OBJECT_ID('tempdb..#TempCSDBatchBulkJob') IS NOT NULL
				   DROP TABLE #TempCSDBatchBulkJob;
		IF OBJECT_ID('tempdb..#tempBulkFileTable') IS NOT NULL
				   DROP TABLE #tempBulkFileTable;

		EXEC [dbo].[AddUpdateBulkCommodityFileJob] 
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
			,[BulkCommodityFileJobID] int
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
			SELECT ms.MasterSupplierIdentificationID, ms.SupplierNumber, MAX(A.EditDate)  AS EditDate, FileNumber = ROW_NUMBER() OVER(ORDER BY ms.MasterSupplierIdentificationID)
			FROM   dbo.[MasterCommodity] A WITH (NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
			INNER JOIN dbo.[MasterSupplierIdentification] ms WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
			INNER JOIN SupplierCommoditiesBulkFileXMLLastWriteDates v3 with(nolock) on v3.MasterSupplierIdentificationID = ms.MasterSupplierIdentificationID
			WHERE ( @BulkType = 'full')   -- Date does not matter
			OR	  ( @BulkType = 'monthly' AND  ( cast( A.EditDate as date) >=  cast( @firstDayOfMonthDate as date)  AND  cast( A.EditDate as date) <=  cast( @lastDayOfMonthDate as date) ) )
			OR    ( @BulkType = 'daily' AND    ( cast( A.EditDate as date) = CAST(@PreviousdDayDate AS DATE) )) 
			GROUP BY ms.MasterSupplierIdentificationID, ms.SupplierNumber
		) 
 
		INSERT INTO #TempCSDBatchBulkJob  
		SELECT  (FileNumber-1)/@BulkFileLimit+1 as FileNumber,
			CONCAT( @BulkType,'_commodity_',Replace(CONVERT(char(10), @Date,126),'-','_'),'_', (FileNumber-1)/@BulkFileLimit+1) as [FileName],
			MasterSupplierIdentificationID,
			SupplierNumber,
			EditDate,
			@Version as [Version], 
			@BulkType as BulkType,
			@BulkFileJobIDOUTPUT as BulkFileJobID
		 
		FROM CTE  
	 
	   --UPDATE THE SUPPLIER COUNT 
		Declare  @TotalSuppliersCount int = (select count(*) as TotalSuppliersCount from #TempCSDBatchBulkJob)

		EXEC [dbo].[AddUpdateBulkCommodityFileJob] 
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
													where BulkCommodityFileJobID = @BulkFileJobIDOUTPUT
													group by BulkCommodityFileJobID )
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
				Where FileNumber = @BulkFileRowCnt AND BulkCommodityFileJobID = @BulkFileJobIDOUTPUT
	 			Group by [FileName] ,FileNumber

				EXEC dbo.AddUpdateBulkCommodityFile 
				@BulkFileID = 0,
				@FileName = @FileNameINPUT,
				@FileNumber = @FileNumberINPUT,
				@Version = @Version,
				@BulkType = @BulkType,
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


				INSERT INTO BulkCommodityFileSupplier( [BulkFileID], [MasterSupplierIdentificationID], [SupplierNumber], [SupplierEditDate])
				Select @BulkFileIDOutput as [BulkFileID] ,[MasterSupplierIdentificationID],[SupplierNumber],[EditDate]  as  [SupplierEditDate]  
				From #TempCSDBatchBulkJob 
				Where FileNumber = @BulkFileRowCnt  
		

				INSERT INTO BulkCommodityFileSupplierLog( [BulkCommodityFileSupplierID], [BulkCommodityFileID], [MasterSupplierIdentificationID], [SupplierNumber], [SupplierEditDate])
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
				FileNumber , BulkCommodityFileID
			from BulkCommodityFile 
			WHERE BulkCommodityFileJobID = @BulkFileJobIDOUTPUT
		)  
		select * into #tempBulkFileTable from CTE
			   		 	  	  	     
		UPDATE
			BulkCommodityFile
		SET
			BulkCommodityFile.BatchNumber = #tempBulkFileTable.BatchNumber
		FROM BulkCommodityFile  INNER JOIN #tempBulkFileTable  ON BulkCommodityFile.BulkCommodityFileID = #tempBulkFileTable.BulkCommodityFileID	
		----------------------------------------------------------------------------------------------------------------------------------------------------
	 
    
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
