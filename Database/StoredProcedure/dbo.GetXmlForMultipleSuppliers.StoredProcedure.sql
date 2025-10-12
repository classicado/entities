USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetXmlForMultipleSuppliers]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Selects the details for the specified RequestDetail
-- =============================================
CREATE PROCEDURE [dbo].[GetXmlForMultipleSuppliers]
(
		@MasterSupplierIDStart INT,
		@MasterSupplierIDEnd INT

)
AS
BEGIN
	SET NOCOUNT ON;	

	DECLARE @MasterSupplierIdentificationID INT

	create table #Tempxml (SuppID [int] IDENTITY(1,1) NOT NULL, SuppliersXML [varchar] (7000) )
	DECLARE @periodTwo TABLE ( yourXML [varchar] (max))


	SET @MasterSupplierIdentificationID = @MasterSupplierIDStart;
		WHILE @MasterSupplierIdentificationID <= @MasterSupplierIDEnd
		BEGIN

			DECLARE @xml AS NVARCHAR(MAX)
			DECLARE @SupplierIdentification NVARCHAR(MAX)
			DECLARE @SupplierContact NVARCHAR(MAX)
			DECLARE @SupplierAddress NVARCHAR(MAX)
			DECLARE @SupplierBankAccount NVARCHAR(MAX)
			DECLARE @IncomeTax NVARCHAR(MAX)
			DECLARE @SupplierOwnership NVARCHAR(MAX)
			DECLARE @SupplierBBBEE NVARCHAR(MAX)


			SET @SupplierIdentification = (
				SELECT 
						msd.SupplierClassificationID,
						msd.SupplierSubClassificationID,
						msd.GovernmentTypeID,
						msd.LegalName,
						msd.TradingName,
						msd.SAIDNumber,	
						msd.ForeignIDNumber,	
						msd.ForeignPassportNumber,
						msd.WorkPermitNumber,	
						msd.SACompanyNumber,	
						msd.ForeignCompanyRegistrationNumber,	
						msd.InternationalSecuritiesIdentificationNumber,	
						msd.SATrustRegistrationNumber,
						msd.ForeignTrustRegistrationNumber,
						msd.CountryOfOriginID,
						year(msd.RegistrationDate) * 10000 + month(msd.RegistrationDate) * 100 + day(msd.RegistrationDate) as RegistrationDate
				from       [dbo].[MasterSupplierIdentification] msi WITH(NOLOCK)
				INNER JOIN [dbo].[LinkMasterSupplierIdentification] lmsi WITH(NOLOCK)
					ON		lmsi.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
				INNER JOIN [dbo].[MasterSupplierDetail]msd WITH(NOLOCK)
					 ON		(lmsi.MasterSupplierDetailID = MSD.MasterSupplierDetailID 
					AND     msi.MasterSupplierIdentificationID = @MasterSupplierIdentificationID)

			FOR XML PATH('SupplierIdentification')
			)

			SET @SupplierContact =
					(
					select
					mc.IsPreferred,	
					mc.Name	,
					mc.Surname,	
					mc.ContactTypeID,
					mc.EmailAddress,	
					mc.TelephoneNumber,	
					mc.CellphoneNumber,	
					mc.FaxNumber,	
					mc.PreferredCommunicationMethodID,
					mc.TollFreeNumber,
					mc.WebsiteAddress 
					from  [dbo].[MasterContact] mc WITH(NOLOCK)
					inner join  [dbo].[LinkMasterSupplierContact] lmsc WITH(NOLOCK)
					on mc.MasterContactID = lmsc.MasterContactID
					inner join [dbo].[MasterSupplierIdentification] msi WITH(NOLOCK)
					on (msi.MasterSupplierIdentificationID = lmsc.MasterSupplierID
					AND lmsc.MasterSupplierID = @MasterSupplierIdentificationID)
					FOR XML PATH('SupplierContact')
					)

			SET @SupplierAddress =
			(
				select
					ma.AddressTypeID,
					ma.CountryID,
					ma.ProvinceID,
					ma.MunicipalityID,
					ma.SuburbID,
					ma.SameAsPostal,
					ma.SameAsDelivery,
					ma.SameAsPhysical,
					ma.SameAsPayment,
					ma.IsPreferred,
					ma.IsActive,
					ma.AddressLine1,
					ma.AddressLine2,
					ma.PostalCode,
					ma.CreatedUserID,
					ma.CreatedDate,
					ma.EditUserID,
					ma.EditDate,
					ma.CityID,
					ma.WardID,
					ma.DistrictID
				from   [dbo].[MasterAddress] ma WITH(NOLOCK)
				inner join   [dbo].[LinkMasterSupplierAddress]lmsa WITH(NOLOCK)
				on ma.MasterAddressID = lmsa.MasterAddressID
				inner join [dbo].[MasterSupplierIdentification] msi WITH(NOLOCK)
				on (msi.MasterSupplierIdentificationID = lmsa.MasterSupplierID
				AND lmsa.MasterSupplierID = @MasterSupplierIdentificationID)
	
			FOR XML PATH('SupplierAddress')
			)

			SET @SupplierBankAccount = (
				SELECT
					   mba.[AccountHolder]
					  ,mba.[BranchNumber]
					  ,mba.[AccountNumber]
					  ,mba.[BankAccountTypeID]
				from   [dbo].[MasterBankAccount] mba WITH(NOLOCK)
				inner join [dbo].[LinkMasterSupplierBankAccount]  lrsba WITH(NOLOCK)
				on mba.MasterBankAccountID= lrsba.MasterBankAccountID
				inner join [dbo].[MasterSupplierIdentification] msi WITH(NOLOCK)
				on (msi.MasterSupplierIdentificationID = lrsba.MasterSupplierID
				AND lrsba.MasterSupplierID = @MasterSupplierIdentificationID)
			FOR XML PATH('SupplierBankAccount')
			)

			SET @IncomeTax = (
				SELECT
					   mt.[IsRegistered]
					  ,mt.[IncomeTaxNumber]
					  ,mt.[PAYENumber]
					  ,mt.[VATNumber]
					  ,mt.[IsTaxDeclarationAccepted]
					  ,mt.[IsTaxClearanceExemption]
					  ,mt.[TaxClearanceExemptionReasonID]
					  ,mt.[TaxClearanceCertificateNumber]
					  ,year(mt.[TaxClearanceCertificateExpiryDate]) * 10000 + month(mt.[TaxClearanceCertificateExpiryDate]) * 100 + day(mt.[TaxClearanceCertificateExpiryDate]) as [TaxClearanceCertificateExpiryDate]
				from   [dbo].[MasterTax] mt WITH(NOLOCK)
				inner join [dbo].[LinkMasterSupplierTax] lmst WITH(NOLOCK)
				on mt.MasterTaxID= lmst.MasterTaxID
				inner join [dbo].[MasterSupplierIdentification] msi WITH(NOLOCK)
				on (msi.MasterSupplierIdentificationID = lmst.MasterSupplierID
				AND lmst.MasterSupplierID = @MasterSupplierIdentificationID)
			FOR XML PATH('IncomeTax') 
			)

			SET @SupplierOwnership = (
				SELECT  
					   mo.[IsRegistered]
					  ,mo.IDTypeID
					  ,mo.[IDNumber]
					  ,mo.[SAIDNumber]
					  ,mo.[ForeignPassportNumber] 
					  ,mo.CountryID
					  ,mo.[Name]
					  ,mo.[Surname]
					  ,mo.DirectorTypeID
					  ,mo.DirectorStatusID
					  ,year(mo.[AppointmentDate]) * 10000 + month(mo.[AppointmentDate]) * 100 + day(mo.[AppointmentDate]) as [AppointmentDate]
				from   [dbo].[MasterOwnership]  Mo WITH(NOLOCK)
				inner join [dbo].[LinkMasterSupplierOwnership]  lmo WITH(NOLOCK)
				on mo.MasterOwnershipID= lmo.MasterOwnershipID
				inner join [dbo].[MasterSupplierIdentification] msi WITH(NOLOCK)
				on (msi.MasterSupplierIdentificationID = lmo.MasterSupplierID
				AND lmo.MasterSupplierID = @MasterSupplierIdentificationID)
			FOR XML PATH('SupplierOwnership')
			)


				SET @SupplierBBBEE = (
				SELECT  
					   mb.[IsNotAvailable]
					  ,mb.[IsNonCompliantContributorAcknowledgement]
					  ,mb.[IsAreExemptedMicroEnterprise]
					  ,mb.[EMESectorCharter]
					  ,mb.[RevenueEqualLessEMEThreshold]
					  ,mb.BBBEEVerificationRegulatorID
					  ,mb.SANASBBBEEVerificationAgencyID
					  ,mb.[BBBEEStatusLevelOfContributorID]
				from   [dbo].[MasterBBBEE]  mb WITH(NOLOCK)
				inner join [dbo].[LinkMasterSupplierBBBEE]  lmsb WITH(NOLOCK)
				on mb.MasterBBBEEID = lmsb.MasterBBBEEID
				inner join [dbo].[MasterSupplierIdentification] msi WITH(NOLOCK)
				on (msi.MasterSupplierIdentificationID = lmsb.MasterSupplierID
				AND lmsb.MasterSupplierID = @MasterSupplierIdentificationID)
	
			FOR XML PATH('SupplierBBBEE')
			)

			Print 'at End of SELECT Chain statements'
			declare @SupplierNumber varchar (10) = (select SupplierNumber from MasterSupplierIdentification WITH(NOLOCK) where MasterSupplierIdentificationID = @MasterSupplierIdentificationID)
	
			Print 'at declare @SupplierNumber'
			Print @MasterSupplierIdentificationID
			Print @SupplierNumber

			set @xml = '<Supplier >' + @SupplierIdentification  + '<SupplierContacts >' + @SupplierContact + '</SupplierContacts >'+  '<SupplierAddresses>' +
						  @SupplierAddress + '</SupplierAddresses>' + '<SupplierBankAccounts>' + @SupplierBankAccount + '</SupplierBankAccounts>' +
						   @IncomeTax + '<SupplierOwnerships>' + @SupplierOwnership   + '</SupplierOwnerships>' +
						   @SupplierBBBEE  + '</Supplier>'




				insert into #Tempxml (SuppliersXML) SELECT (@xml) 

				DECLARE @period TABLE ( yourXML XML )
				Insert into  @period (yourXML) select SuppliersXML  from #Tempxml

				delete from #Tempxml


				UPDATE @period 
				SET yourXML.modify('insert attribute SupplierNumber {sql:variable("@SupplierNumber")}  as first into (/Supplier)[1]') 

				insert into @periodTwo (yourXML) select cast(yourXML as varchar(max)) from @period

				delete @period

				set @MasterSupplierIdentificationID = @MasterSupplierIdentificationID + 1



		END;

	DECLARE @concatenated NVARCHAR(max)
	SET @concatenated = ''

	SELECT @concatenated = @concatenated + yourXML + '' FROM @periodTwo

	select CAST(@concatenated AS XML) FOR XML PATH('Suppliers')


	drop table #Tempxml
	delete @periodTwo

	PRINT 'Done WHILE LOOP';



END

GO
