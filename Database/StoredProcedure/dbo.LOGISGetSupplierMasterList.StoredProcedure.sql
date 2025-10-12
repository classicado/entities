USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierMasterList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns a list of supplier master records for use on the LOGIS system
	AUTHOR:		JF van der Wateren

	DATE:		16/02/2016
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	15/02/2016	JF van der Wateren	1.0.0.0		Created
	25/04/2016	JF van der Wateren	2.0.0.0		Added NOLOCK to select statement in sub query and limit 
												resuts to first 999 records.
	14/06/2016  G Mathai			2.1.0.0		Added Supplier Registration Security Number to the query.
	30/03/2017  G.Mathai			2.2.0.0		Added additional SID - Foreign Company Registration Number, Non Profit Organisation Number, Organ of State ID Number
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierMasterList]
@SupplierNumber VARCHAR(11),
@tradingName varchar(50),
@legalName varchar(500),
@subClassification varchar(70),
@saCompanyNumber varchar(50),
@saIDNumber varchar(50),
@foreignIDNumber varchar(50),
@workPermitNumber varchar(50),
@foreignPassportNumber varchar(50),
@saTrustRegistrationNumber varchar(50),
@foreignTrustRegistrationNumber varchar(50),
@foreignCompanyRegistrationNumber varchar(50),
@nonProfitOrganisationNumber varchar(50),
@organOfStateNumber varchar(50)
AS
	SET NOCOUNT ON;	
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT		TOP 999
				[MasterSupplierIdentification].SupplierNumber, 
				CONVERT(VARCHAR(50), [MasterSupplierIdentification].SupplierRegistrationSecurityNumber) AS SupplierRegistrationSecurityNumber,
				ISNULL([MasterSupplierDetail].TradingName,'') [TradingName],
				ISNULL([MasterSupplierDetail].LegalName,'') [LegalName],
				ISNULL([MDSupplierSubClassification].Name,'') [SubClassification],
				ISNULL([MasterSupplierDetail].SACompanyNumber,'')[SACompanyNumber],				
				ISNULL([MasterSupplierDetail].SAIDNumber,'') [SAIDNumber],
				ISNULL([MasterSupplierDetail].ForeignIDNumber,'') [ForeignIDNumber],
				ISNULL([MasterSupplierDetail].WorkPermitNumber,'') [WorkPermitNumber],
				ISNULL([MasterSupplierDetail].ForeignPassportNumber,'') [ForeignPassportNumber], 
				ISNULL([MasterSupplierDetail].SATrustRegistrationNumber,'') [SATrustRegistrationNumber], 
				ISNULL([MasterSupplierDetail].ForeignTrustRegistrationNumber,'') [ForeignTrustRegistrationNumber], 
				[MasterSupplierIdentification].IsActive,
				ISNULL([MasterAddress].IsPreferred,0) [IsPreferred],
				ISNULL([MasterAddress].MasterAddressID,0) [MasterAddressID],
				CASE ISNULL([MDAddressType].Name,'') WHEN '' THEN '' ELSE 'Physical' END [Address Type],
				ISNULL([MasterAddress].AddressLine1,'') [AddressLine1],
				ISNULL([MasterAddress].AddressLine2,'') [AddressLine2],				
				ISNULL([MDSuburb].Name,'') [Suburb],
				ISNULL([MDCity].Name,'') [City],
				ISNULL([MDProvince].Name,'') [Province],
				ISNULL([MDMunicipality].Name,'') [Municipality],
				ISNULL([MDDistrict].Name,'') [District],
				ISNULL([MDCountry].Name,'') [Country],
				ISNULL([MasterAddress].PostalCode,'') [Postalcode],
				ISNULL([MasterSupplierDetail].[ForeignCompanyRegistrationNumber],'') [ForeignCompanyRegistrationNumber],
				ISNULL([MasterSupplierDetail].[NonProfitOrganisationNumber],'') [NonProfitOrganisationNumber],
				ISNULL([MasterSupplierDetail].[OoSIDNumber],'') [OrganOfStateSupplierIdNumber]
	FROM		[MasterSupplierIdentification] WITH (NOLOCK)
	INNER JOIN	[MasterSupplierDetail] WITH (NOLOCK) ON [MasterSupplierDetail].MasterSupplierIdentificationID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MDSupplierSubClassification] WITH (NOLOCK) ON [MDSupplierSubClassification].SupplierSubClassificationID = [MasterSupplierDetail].SupplierSubClassificationID
	LEFT JOIN	(
					SELECT [LinkMasterSupplierAddress].MasterAddressID, [LinkMasterSupplierAddress].MasterSupplierID
					FROM [LinkMasterSupplierAddress] WITH (NOLOCK) 
					INNER JOIN [MasterAddress] WITH (NOLOCK) ON [MasterAddress].MasterAddressID = [LinkMasterSupplierAddress].MasterAddressID
					LEFT JOIN	[MDAddressType] WITH (NOLOCK) ON [MDAddressType].AddressTypeID = [MasterAddress].AddressTypeID					
					WHERE		(
									([MDAddressType].Name = 'Physical' AND [MasterAddress].IsPreferred = 1)
								OR	([MasterAddress].SameAsPhysical = 1 AND [MDAddressType].Name <> 'Physical')
								OR	([MasterAddress].IsPreferred = 0 AND [MDAddressType].Name = 'Physical')
								)
				) [LinkMasterSupplierAddress] ON [LinkMasterSupplierAddress].MasterSupplierID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	LEFT JOIN	[MasterAddress] WITH (NOLOCK) ON [MasterAddress].MasterAddressID = [LinkMasterSupplierAddress].MasterAddressID 
	LEFT JOIN	[MDAddressType] WITH (NOLOCK) ON [MDAddressType].AddressTypeID = [MasterAddress].AddressTypeID
	LEFT JOIN	[MDSuburb] WITH (NOLOCK) ON [MDSuburb].SuburbID = [MasterAddress].SuburbID
	LEFT JOIN	[MDCity] WITH (NOLOCK) ON [MDCity].CityID = [MasterAddress].CityID
	LEFT JOIN	[MDMunicipality] WITH (NOLOCK) ON [MDMunicipality].MunicipalityID = [MasterAddress].MunicipalityID
	LEFT JOIN	[MDDistrict] WITH (NOLOCK) ON [MDDistrict].DistrictID = [MasterAddress].DistrictID
	LEFT JOIN	[MDProvince] WITH (NOLOCK) ON [MDProvince].ProvinceID = [MasterAddress].ProvinceID
	LEFT JOIN	[MDCountry] WITH (NOLOCK) ON [MDCountry].CountryID = [MasterAddress].CountryID		
	WHERE		([MasterSupplierIdentification].SupplierNumber = @supplierNumber OR ISNULL(@supplierNumber,'') = '')
	AND			([MasterSupplierDetail].TradingName LIKE @tradingName +'%' OR ISNULL(@tradingName,'') = '')
	AND			([MasterSupplierDetail].LegalName LIKE @legalName +'%' OR ISNULL(@legalName,'') = '')
	AND			([MDSupplierSubClassification].Name = @subClassification OR ISNULL(@subClassification,'') = '')
	AND			(
					    ([MasterSupplierDetail].SACompanyNumber = @saCompanyNumber OR ISNULL(@saCompanyNumber,'') = '') 
					AND ([MasterSupplierDetail].SAIDNumber = @saIDNumber OR ISNULL(@saIDNumber,'') = '')
					AND ([MasterSupplierDetail].ForeignIDNumber = @foreignIDNumber OR ISNULL(@foreignIDNumber,'') = '')
					AND ([MasterSupplierDetail].WorkPermitNumber = @workPermitNumber OR ISNULL(@workPermitNumber,'') = '')
					AND ([MasterSupplierDetail].ForeignPassportNumber = @foreignPassportNumber OR ISNULL(@foreignPassportNumber,'') = '')
					AND ([MasterSupplierDetail].SATrustRegistrationNumber = @saTrustRegistrationNumber OR ISNULL(@saTrustRegistrationNumber,'') = '')
					AND ([MasterSupplierDetail].ForeignTrustRegistrationNumber = @foreignTrustRegistrationNumber OR ISNULL(@foreignTrustRegistrationNumber,'') = '')
					AND ([MasterSupplierDetail].ForeignCompanyRegistrationNumber = @foreignCompanyRegistrationNumber OR ISNULL(@foreignCompanyRegistrationNumber,'') = '')
					AND ([MasterSupplierDetail].NonProfitOrganisationNumber = @nonProfitOrganisationNumber OR ISNULL(@nonProfitOrganisationNumber,'') = '')
					AND ([MasterSupplierDetail].OoSIDNumber = @organOfStateNumber OR ISNULL(@organOfStateNumber,'') = '')
				)
GO
