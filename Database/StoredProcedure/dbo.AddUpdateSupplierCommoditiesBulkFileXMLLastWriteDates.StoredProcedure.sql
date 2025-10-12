USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierCommoditiesBulkFileXMLLastWriteDates]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateSupplierCommoditiesBulkFileXMLLastWriteDates]
 (
	 @MasterSupplierIdentificationID int  
 	,@LastModifiedDate  DateTime = null 
	,@LastFileSize varchar(100) = null
 )
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;
   


IF EXISTS (SELECT * FROM [SupplierCommoditiesBulkFileXMLLastWriteDates] WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID)
BEGIN
    --UPDATE HERE
	UPDATE  [SupplierCommoditiesBulkFileXMLLastWriteDates] SET
			Commodities =  ISNULL(@LastModifiedDate,Commodities)
	        ,LastModifiedDate = ISNULL(@LastModifiedDate,LastModifiedDate)
		    ,LastFileSize = ISNULL(@LastFileSize,LastFileSize)
		 
	WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID

END
ELSE
BEGIN
   -- INSERT HERE
   
   INSERT INTO [SupplierCommoditiesBulkFileXMLLastWriteDates]
	 ( 
		 MasterSupplierIdentificationID
		,LastModifiedDate
		,Commodities
		,LastFileSize
	  )
	  VALUES 
	  (
	     @MasterSupplierIdentificationID
		,@LastModifiedDate
		,@LastModifiedDate
		,@LastFileSize
	  )
END
 
	  
END
GO
