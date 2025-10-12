USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierCommodityBulkFileXMLLastWriteDates]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateSupplierCommodityBulkFileXMLLastWriteDates]
 (
	 @MasterSupplierIdentificationID int 
	,@SupplierIdentification DateTime = null
	,@Commodities DateTime = null
)
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;

IF EXISTS (SELECT * FROM [SupplierCommoditiesBulkFileXMLLastWriteDates] WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID)
BEGIN
    --UPDATE HERE
	UPDATE  [SupplierBulkFileXMLLastWriteDatesV3] SET
			 SupplierIdentification = ISNULL(@SupplierIdentification,SupplierIdentification)
			,Commodities = ISNULL(@Commodities,Commodities)
	WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID

END
ELSE
BEGIN
   -- INSERT HERE   
   INSERT INTO [SupplierCommoditiesBulkFileXMLLastWriteDates]
	
	 ( 
		 MasterSupplierIdentificationID
		,[SupplierIdentification]
		,[Commodities]
	  )
	  VALUES 
	  (
	     @MasterSupplierIdentificationID
		,@SupplierIdentification
		,@Commodities
	  )
END
 
	  
END
GO
