USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierBulkFileXMLLastWriteDatesV2]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE PROCEDURE [dbo].[AddUpdateSupplierBulkFileXMLLastWriteDatesV2]
 (
	 @MasterSupplierIdentificationID int 
	,@LastModifiedDate DateTime = null 
	,@LastFileSize varchar(100)  = null
 )
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;
   


IF EXISTS (SELECT * FROM [SupplierBulkFileXMLLastWriteDatesV2] WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID)
BEGIN
    --UPDATE HERE
	UPDATE  [SupplierBulkFileXMLLastWriteDatesV2] SET
	     LastModifiedDate = ISNULL(@LastModifiedDate,LastModifiedDate)
		 ,LastFileSize = ISNULL(@LastFileSize,LastFileSize)
		 
	WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID

END
ELSE
BEGIN
   -- INSERT HERE
   
   INSERT INTO [SupplierBulkFileXMLLastWriteDatesV2]
	
	 ( 
		 MasterSupplierIdentificationID
		,LastModifiedDate
		,LastFileSize
		 
	  )
	  VALUES 
	  (
	     @MasterSupplierIdentificationID
		,@LastModifiedDate
		,@LastFileSize
		 
	  )
END
 
	  
END
 
GO
