USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SelectSuppliersAndWriteSupplierBulkFileCommodityXMLV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 10 Nov 2015

-- Description:	exec [dbo].[SelectSuppliersAndWriteSupplierBulkFileCommodityXMLV2] '', 'Daily', '1900-01-01','1900-01-01', '1', '1', '1', '1',3250,3252,'No'
-- =============================================
/*


DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = 'MAAA0000557');


	exec [dbo].[SelectSuppliersAndWriteSupplierBulkFileCommodityXMLV2] 

	*/
CREATE PROCEDURE [dbo].[SelectSuppliersAndWriteSupplierBulkFileCommodityXMLV2]  
AS
	BEGIN


 
    SET NOCOUNT ON; 
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	
	IF OBJECT_ID('tempdb..##TempSupplierBulkFileCommodityXMLTableV2', 'U') IS NOT NULL 
		DROP TABLE ##TempSupplierBulkFileCommodityXMLTableV2

	Create table ##TempSupplierBulkFileCommodityXMLTableV2
    ( 
        [SupplierCounterIndex] int 
        ,[MasterSupplierIdentificationID] int 
		,SupplierNumber  varchar(20)
    ) 
  
	;WITH CTE AS
	(
		SELECT  MasterSupplierIdentificationID,SupplierNumber,EditDate,SupplierCounterIndex = ROW_NUMBER() OVER(ORDER BY MasterSupplierIdentificationID)
		FROM MasterSupplierIdentification msi wITH(nolock)
		WHERE
		   (cast( msi.EditDate as date) = cast(  GETDATE()  as date) )  
			  or
		 	 (cast( msi.EditDate as date) =  cast(dateadd(DAY,-1,getdate()) as date ) )

			 --REmove the conditions if you want to target all the suppliers
	) 
 

    INSERT INTO ##TempSupplierBulkFileCommodityXMLTableV2  
    SELECT  SupplierCounterIndex,MasterSupplierIdentificationID,SupplierNumber
    FROM CTE 


Declare  @TotalSuppliersCount int = (select count(*) as TotalSuppliersCount from ##TempSupplierBulkFileCommodityXMLTableV2)
Declare @xx int = 1; 
Declare @WrittenSupplierCounter int = 0; 


	WHILE @xx <= @TotalSuppliersCount
	BEGIN 

		 Declare @MasterSupplierIdentificationIDCurrent varchar(11)
		 Declare @SupplierNumberCurrent varchar(20)
		 Select @MasterSupplierIdentificationIDCurrent = MasterSupplierIdentificationID,@SupplierNumberCurrent = SupplierNumber from ##TempSupplierBulkFileCommodityXMLTableV2
		 where @xx = SupplierCounterIndex

		 Declare @returnValue int = 0;

		 BEGIN TRY  
			EXEC @returnValue = [AddUpdateMasterSupplierCommodityBulkFileXMLV2] @MasterSupplierIdentificationIDCurrent
		 END TRY  
		 BEGIN CATCH  
			-- Execute error retrieval routine.  
			INSERT INTO [MasterSupplierCommodityBulkFileXMLV2FailedLog] ([MasterSupplierIdentificationID],[SupplierNumber] ,[ErrorMessage] ,[CreatedDate] )
			VALUES(@MasterSupplierIdentificationIDCurrent,@SupplierNumberCurrent ,ERROR_MESSAGE(),GETDATE() )
			-- Perhaps log the failed supplier records, maybe send email of the failed ones.  
		 END CATCH;

		 SET @WrittenSupplierCounter = @WrittenSupplierCounter + @returnValue;
		 SET @xx = @xx + 1
	END

	--print  CAST(@WrittenSupplierCounter as nvarchar) + ' written records out of '+ CAST(@TotalSuppliersCount as nvarchar) + ' records' 

	 
 
 END
GO
