USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierBulkFileXMLLastWriteDatesV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE PROCEDURE [dbo].[AddUpdateSupplierBulkFileXMLLastWriteDatesV3]
 (
	 @MasterSupplierIdentificationID int 
	,@SupplierIdentification DateTime = null
	,@Accreditations DateTime = null
	,@Addresses DateTime = null
	,@Associations DateTime = null
	,@BankAccount DateTime = null
	,@Commodities DateTime = null
	,@Contacts DateTime = null
	,@IndustryClassifications DateTime = null
	,@Directors DateTime = null
	,@OwnershipNonNaturals DateTime = null
	,@Tax DateTime = null
	,@BBBEE DateTime = null
 )
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;
   


IF EXISTS (SELECT * FROM [SupplierBulkFileXMLLastWriteDatesV3] WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID)
BEGIN
    --UPDATE HERE
	UPDATE  [SupplierBulkFileXMLLastWriteDatesV3] SET
	     SupplierIdentification = ISNULL(@SupplierIdentification,SupplierIdentification)
		,Accreditations = ISNULL(@Accreditations,Accreditations)
		,Addresses = ISNULL(@Addresses,Addresses)
		,Associations = ISNULL(@Associations,Associations)
		,BankAccount = ISNULL(@BankAccount,BankAccount)
		,Commodities = ISNULL(@Commodities,Commodities)
		,Contacts = ISNULL(@Contacts,Contacts)
		,IndustryClassifications = ISNULL(@IndustryClassifications,IndustryClassifications)
		,Directors = ISNULL(@Directors,Directors)
		,OwnershipNonNaturals = ISNULL(@OwnershipNonNaturals,OwnershipNonNaturals)
		,Tax = ISNULL(@Tax,Tax)
		,BBBEE = ISNULL(@BBBEE,BBBEE)
	WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID

END
ELSE
BEGIN
   -- INSERT HERE
   
   INSERT INTO [SupplierBulkFileXMLLastWriteDatesV3]
	
	 ( 
		 MasterSupplierIdentificationID
		,[SupplierIdentification]
		,[Accreditations]
		,[Addresses]
		,[Associations]
		,[BankAccount]
		,[Commodities]
		,[Contacts]
		,[IndustryClassifications]
		,[Directors]
		,[OwnershipNonNaturals]
		,[Tax]
		,[BBBEE]
	  )
	  VALUES 
	  (
	     @MasterSupplierIdentificationID
		,@SupplierIdentification
		,@Accreditations
		,@Addresses
		,@Associations
		,@BankAccount
		,@Commodities
		,@Contacts
		,@IndustryClassifications
		,@Directors
		,@OwnershipNonNaturals
		,@Tax
		,@BBBEE
	  )
END
 
	  
END
 
GO
