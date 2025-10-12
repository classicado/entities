USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[PopulateDailySupplierData]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE PROCEDURE [dbo].[PopulateDailySupplierData]
 
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;
   
	INSERT INTO DailySupplierData
	
	 ( 
		[CreatedDate],[MasterSupplierIdentificationID],[SupplierNumber],[SupplierCreatedDate],[SupplierEditDate],CommodityBulkFileXMLV1 ,CommodityBulkFileXMLV2 
		,SupplierIdentificationEditDate
		,AccreditationsEditDate
		,AddressesEditDate
		,AssociationsEditDate
		,BankAccountEditDate
		,CommoditiesEditDate
		,ContactsEditDate
		,IndustryClassificationEditDate
		,DirectorsEditDate
		,OwnershipNonNaturalsEditDate
		,TaxEditDate
		,BBBEEEditDate
	  )

	SELECT   
		GETDATE(),msi.[MasterSupplierIdentificationID],msi.[SupplierNumber], msi.[CreatedDate],msi.[EditDate]
		,( select x.XMLFileSize from PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV1 x with(nolock) where x.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID)
		,( select x.XMLFileSize from PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV2 x with(nolock) where x.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID)
		,msi.EditDate AS 'SupplierIdentificationEditDate'
		,(select top 1  a.EditDate from MasterAccreditation a 
			INNER JOIN LinkMasterSupplierAccreditation l on l.MasterAccreditationID = a.MasterAccreditationID and l.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			order by a.EditDate DESC
		 ) AS 'AccreditationsEditDate'

		,(select top 1  a.EditDate from MasterAddress a 
			INNER JOIN LinkMasterSupplierAddress l on l.MasterAddressID = a.MasterAddressID and l.MasterSupplierID = msi.MasterSupplierIdentificationID
			order by a.EditDate DESC
		 ) AS 'AddressesEditDate'

		,(select top 1  a.EditDate from MasterSupplierAssociation a 
			where a.MasterSupplierIdentificationIDRequested = msi.MasterSupplierIdentificationID
			or a.MasterSupplierIdentificationIDRequestor = msi.MasterSupplierIdentificationID 
			order by a.EditDate DESC
		 ) AS 'AssociationsEditDate'

		,(select top 1  a.EditDate from MasterBankAccount a 
			INNER JOIN LinkMasterBankAccount l on l.MasterBankAccountID = a.MasterBankAccountID and l.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			order by a.EditDate DESC
		 ) AS 'BankAccountEditDate'

		,(select top 1  a.EditDate from PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV2 a where a.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID 
		 ) AS 'CommoditiesEditDate'

		,(select top 1  a.EditDate from MasterContact a 
			INNER JOIN LinkMasterSupplierContact l on l.MasterContactID = a.MasterContactID and l.MasterSupplierID = msi.MasterSupplierIdentificationID
			order by a.EditDate DESC
		 ) AS 'ContactsEditDate'

		,(select top 1  a.EditDate from MasterIndustryClassification a where a.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			order by a.EditDate DESC
		 ) AS 'IndustryClassificationEditDate'

		,( 
			select top 1 a.EditDate FROM [dbo].[MasterOwnership] a
			INNER JOIN [dbo].[LinkMasterSupplierOwnership] lmsc   WITH (NOLOCK) ON  lmsc.[MasterSupplierID] = msi.[MasterSupplierIdentificationID] AND lmsc.[MasterOwnershipID] = a.[MasterOwnershipID]
			order by a.EditDate DESC 
		 ) AS 'DirectorsEditDate'

		,(select top 1  a.EditDate from MasterOwnershipNonNatural a 
			INNER JOIN LinkMasterSupplierOwnershipNonNatural l on l.MasterOwnershipNonNaturalID = a.MasterOwnershipNonNaturalID and l.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			order by a.EditDate DESC
		 ) AS 'OwnershipNonNaturalsEditDate'

		,(select top 1  a.EditDate from MasterTax a 
			INNER JOIN LinkMasterSupplierTax l on l.MasterTaxID = a.MasterTaxID and l.MasterSupplierID = msi.MasterSupplierIdentificationID
			order by a.EditDate DESC
		 ) AS 'TaxEditDate'

		,(select top 1  a.EditDate from MasterBBBEEDetails a 
			INNER JOIN LinkMasterSupplierBBBEEDetails l on l.MasterBBBEEDetailsID = a.MasterBBBEEDetailsID and l.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			order by a.EditDate DESC
		 ) AS 'BBBEEEditDate'
	FROM MasterSupplierIdentification msi 
	WHERE
		(
		   cast(msi.CreatedDate as date) > = cast(GETDATE() as date)  or cast(msi.EditDate  as date) > = cast(GETDATE() as date)
		 )  
		and 
		msi.MasterSupplierIdentificationID not in 
		( select d.[MasterSupplierIdentificationID] from DailySupplierData d where cast(d.CreatedDate as date) > = cast(GETDATE() as date)  )
	  
END
 

GO
