USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileHeader_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--   [dbo].[GetBulkFileHeader_XMLV3] 3532,0
CREATE PROCEDURE [dbo].[GetBulkFileHeader_XMLV3] (  @BulkFileJobID int =3405 ,@ShowDates bit =1,@FileNumber int =1,@PageSize int = 20000)
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
  

  IF @ShowDates = 1 
  BEGIN 
	Select (
   
		select DISTINCT
		 f.FileName as 'FileName'
		,f.FileNumber
		,msi.MasterSupplierIdentificationID
		,msi.SupplierNumber 
		,msi.CreatedDate as 'SupplierCreatedDate'
		,msi.EditDate as 'SupplierEditDate'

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
		from BulkFile f
		INNER JOIN BulkFileSupplier s on s.BulkFileID = f.BulkFileID
		INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID
	/*	 and  -- 25-11-2022 11:37 
		(  --if daily
			(f.BulkType = 'daily' AND dateadd(day,datediff(day,1, msi.EditDate),0) = dateadd(day,datediff(day,1, s.SupplierEditDate),0) )
			OR 
			(f.BulkType = 'monthly' AND convert(varchar(7), msi.EditDate, 126) = convert(varchar(7), s.SupplierEditDate, 126) )
		)*/
		WHERE f.BulkFileJobID = @BulkFileJobID  

		ORDER BY f.FileNumber
		OFFSET (@FileNumber-1)*@PageSize ROWS
		FETCH NEXT @PageSize ROWS ONLY

		FOR XML PATH('Supplier'),  ELEMENTS XSINIL, TYPE  ,ROOT('Suppliers')
	 ) as COL_XML

 END
 ELSE 
 BEGIN 
	Select (
   
		select DISTINCT 
		 f.FileName as 'FileName'
		,f.FileNumber

		,d.MasterSupplierIdentificationID
		,d.SupplierNumber
		,d.SupplierCreatedDate
		,d.SupplierEditDate 

		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.SupplierIdentificationEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'SupplierIdentification' 
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.AccreditationsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'Accreditations' 
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.AddressesEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'Addresses'
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.AssociationsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'Associations'
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.BankAccountEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'BankAccount'
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.CommoditiesEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'Commodities'
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.ContactsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'Contacts'
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.IndustryClassificationEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'IndustryClassification'
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.DirectorsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'Directors'
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.OwnershipNonNaturalsEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'OwnershipNonNaturals'
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.TaxEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'Tax'
		,(case WHEN cast(d.SupplierIdentificationEditDate as date) = cast(d.BBBEEEditDate as date) then Cast(1 AS Bit) else Cast(0 AS Bit) END) as 'BBBEE'

		from BulkFile f
		INNER JOIN BulkFileSupplier s on s.BulkFileID = f.BulkFileID
		INNER JOIN DailySupplierData d on d.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID  and 
		(  --if daily
			(f.BulkType = 'daily' AND dateadd(day,datediff(day,1, d.CreatedDate),0) = dateadd(day,datediff(day,1, s.SupplierEditDate),0) )
			OR 
			(f.BulkType = 'monthly' AND convert(varchar(7), d.CreatedDate, 126) = convert(varchar(7), s.SupplierEditDate, 126) )
		)
		WHERE f.BulkFileJobID = @BulkFileJobID 

		ORDER BY f.FileNumber
		OFFSET (@FileNumber-1)*@PageSize ROWS
		FETCH NEXT @PageSize ROWS ONLY

		FOR XML PATH('Supplier'),  ELEMENTS XSINIL, TYPE  ,ROOT('Suppliers')

	 ) as COL_XML
 END

END
GO
