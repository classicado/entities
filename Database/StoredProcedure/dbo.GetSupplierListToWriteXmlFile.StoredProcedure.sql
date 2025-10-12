USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierListToWriteXmlFile]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- [dbo].[GetSupplierListToWriteXmlFile] 
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierListToWriteXmlFile]
 (
 @MustWriteAllSubsets bit = 0
 ,@MustDownloadAndWriteBulkFileV1 bit = 0
 ,@MustDownloadAndWriteBulkFileV2 bit = 0
 ,@MustDownloadAndWriteBulkFileV3 bit = 0
 )
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;
	 
	 IF @MustWriteAllSubsets = 0  
		 BEGIN
			select 
			 MasterSupplierIdentificationID
			,SupplierNumber
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(SupplierIdentificationEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'SupplierIdentificationEditDate' 
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(AccreditationsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'AccreditationsEditDate' 
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(AddressesEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'AddressesEditDate'
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(AssociationsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'AssociationsEditDate'
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(BankAccountEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'BankAccountEditDate'
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(CommoditiesEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'CommoditiesEditDate'
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(ContactsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'ContactsEditDate'
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(IndustryClassificationEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'IndustryClassificationEditDate'
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(DirectorsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'DirectorsEditDate'
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(OwnershipNonNaturalsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'OwnershipNonNaturalsEditDate'
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(TaxEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'TaxEditDate'
			,(case WHEN cast(SupplierIdentificationEditDate as date) = cast(BBBEEEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'BBBEEEditDate'

			from DailySupplierData
		END 
	ELSE 
	BEGIN
			select DISTINCT top 30000
			 d.MasterSupplierIdentificationID
			,d.SupplierNumber
			,Cast(1 AS Bit) as 'SupplierIdentificationEditDate' 
			,Cast(1 AS Bit) as 'AccreditationsEditDate' 
			,Cast(1 AS Bit) as 'AddressesEditDate'
			,Cast(1 AS Bit) as 'AssociationsEditDate'
			,Cast(1 AS Bit) as 'BankAccountEditDate'
			,Cast(1 AS Bit) as 'CommoditiesEditDate'
			,Cast(1 AS Bit) as 'ContactsEditDate'
			,Cast(1 AS Bit) as 'IndustryClassificationEditDate'
			,Cast(1 AS Bit) as 'DirectorsEditDate'
			,Cast(1 AS Bit) as 'OwnershipNonNaturalsEditDate'
			,Cast(1 AS Bit) as 'TaxEditDate'
			,Cast(1 AS Bit) as 'BBBEEEditDate'

			from MasterSupplierIdentification d
			LEFT JOIN SupplierBulkFileXMLLastWriteDatesV1 v1 on v1.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID
			LEFT JOIN SupplierBulkFileXMLLastWriteDatesV2 v2 on v2.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID
			LEFT JOIN SupplierBulkFileXMLLastWriteDatesV3 v3 on v3.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID
			WHERE 
				(--IF any one of the version still null, then we need to write all
					(@MustDownloadAndWriteBulkFileV1 = 1 AND v1.LastModifiedDate is null ) OR 
					(@MustDownloadAndWriteBulkFileV2 = 1 AND v2.LastModifiedDate  is null) OR 
					(@MustDownloadAndWriteBulkFileV3 = 1 AND v3.SupplierIdentification  is null)
				)
				OR
				(--IF any one of the version is behind the SI EditDate
				 	(@MustDownloadAndWriteBulkFileV1 = 1 AND v1.LastModifiedDate < d.EditDate) OR 
				 	(@MustDownloadAndWriteBulkFileV2 = 1 AND v2.LastModifiedDate <d.EditDate) OR 
					(@MustDownloadAndWriteBulkFileV3 = 1 AND v3.SupplierIdentification <d.EditDate)
				)
				 

	END

END
GO
