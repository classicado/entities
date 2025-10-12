USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SelectSuppliersAndWriteSupplierBulkFileCommodityXMLV3]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SelectSuppliersAndWriteSupplierBulkFileCommodityXMLV3]  
AS
	BEGIN


 
    SET NOCOUNT ON; 
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	
	IF OBJECT_ID('tempdb..##TempSupplierBulkFileCommodityXMLTable', 'U') IS NOT NULL 
		DROP TABLE ##TempSupplierBulkFileCommodityXMLTable

	Create table ##TempSupplierBulkFileCommodityXMLTable
    ( 
        [SupplierCounterIndex] int 
        ,[MasterSupplierIdentificationID] int 
		,SupplierNumber  varchar(20)
    ) 
  
	;WITH CTE AS
	(
		SELECT  MasterSupplierIdentificationID,SupplierNumber,EditDate,SupplierCounterIndex = ROW_NUMBER() OVER(ORDER BY MasterSupplierIdentificationID)
		FROM MasterSupplierIdentification msi wITH(nolock)
	) 
    INSERT INTO ##TempSupplierBulkFileCommodityXMLTable  
    SELECT  SupplierCounterIndex,MasterSupplierIdentificationID,SupplierNumber
    FROM CTE 


	Declare  @TotalSuppliersCount int = (select count(*) as TotalSuppliersCount from ##TempSupplierBulkFileCommodityXMLTable)
	Declare @xx int = 1; 
	Declare @WrittenSupplierCounter int = 0; 


	WHILE @xx <= @TotalSuppliersCount
	BEGIN 

		 Declare @MasterSupplierIdentificationIDCurrent varchar(11)
		 Declare @SupplierNumberCurrent varchar(20)
		 Select @MasterSupplierIdentificationIDCurrent = MasterSupplierIdentificationID,@SupplierNumberCurrent = SupplierNumber from ##TempSupplierBulkFileCommodityXMLTable
		 where @xx = SupplierCounterIndex

		 Declare @returnValue int = 0;

		 BEGIN TRY  
			EXEC @returnValue = [AddUpdateMasterSupplierCommodityBulkFileXMLV3] @MasterSupplierIdentificationIDCurrent
		 END TRY  
		 BEGIN CATCH  
			-- Execute error retrieval routine.  
			INSERT INTO [MasterSupplierCommodityBulkFileXMLV3FailedLog] ([MasterSupplierIdentificationID],[SupplierNumber] ,[ErrorMessage] ,[CreatedDate] )
			VALUES(@MasterSupplierIdentificationIDCurrent,@SupplierNumberCurrent ,ERROR_MESSAGE(),GETDATE() )
			-- Perhaps log the failed supplier records, maybe send email of the failed ones.  
		 END CATCH;

		 SET @WrittenSupplierCounter = @WrittenSupplierCounter + @returnValue;
		 SET @xx = @xx + 1
	END
 
 END
GO
