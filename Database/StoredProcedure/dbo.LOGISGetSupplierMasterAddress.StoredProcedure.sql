USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierMasterAddress]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns supplier master address information for use on the LOGIS system
	AUTHOR:		JF van der Wateren

	DATE:		15/02/2016
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	15/02/2016	JF van der Wateren	1.0.0.0		Created
	06/04/2016	JF van der Wateren	2.0.0.0		Added additional fields
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierMasterAddress] 
@SupplierNumber VARCHAR(11)
AS
	SET NOCOUNT ON;
	DECLARE @TempAddress TABLE
	(
		AddressType varchar(50),
		MasterAddressID int,		
		IsPreferred int
	)

	INSERT INTO @TempAddress
	SELECT		DISTINCT 
				[MDAddressType].Name [AddressType],
				[MasterAddress].MasterAddressID,
				[MasterAddress].IsPreferred
	FROM		[MasterSupplierIdentification] WITH (NOLOCK)
	INNER JOIN	[LinkMasterSupplierAddress] WITH (NOLOCK) ON [LinkMasterSupplierAddress].MasterSupplierID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MasterAddress] WITH (NOLOCK) ON [MasterAddress].MasterAddressID = [LinkMasterSupplierAddress].MasterAddressID	
	INNER JOIN	[MDAddressType] WITH (NOLOCK) ON [MDAddressType].AddressTypeID = [MasterAddress].AddressTypeID
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber

	INSERT INTO @TempAddress
	SELECT		DISTINCT 
				'Physical' [AddressType],
				[MasterAddress].MasterAddressID,
				0 [IsPreferred]
	FROM		[MasterSupplierIdentification] WITH (NOLOCK)
	INNER JOIN	[LinkMasterSupplierAddress] WITH (NOLOCK) ON [LinkMasterSupplierAddress].MasterSupplierID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MasterAddress] WITH (NOLOCK) ON [MasterAddress].MasterAddressID = [LinkMasterSupplierAddress].MasterAddressID	
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber
	AND			[MasterAddress].SameAsPhysical = 1
	
	INSERT INTO @TempAddress
	SELECT		DISTINCT 
				'Delivery' [AddressType],
				[MasterAddress].MasterAddressID,
				0 [IsPreferred]
	FROM		[MasterSupplierIdentification] WITH (NOLOCK)
	INNER JOIN	[LinkMasterSupplierAddress] WITH (NOLOCK) ON [LinkMasterSupplierAddress].MasterSupplierID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MasterAddress] WITH (NOLOCK) ON [MasterAddress].MasterAddressID = [LinkMasterSupplierAddress].MasterAddressID	
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber
	AND			[MasterAddress].SameAsDelivery = 1
	
	INSERT INTO @TempAddress
	SELECT		DISTINCT 
				'Postal' [AddressType],
				[MasterAddress].MasterAddressID,
				0 [IsPreferred]
	FROM		[MasterSupplierIdentification] WITH (NOLOCK)
	INNER JOIN	[LinkMasterSupplierAddress] WITH (NOLOCK) ON [LinkMasterSupplierAddress].MasterSupplierID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MasterAddress] WITH (NOLOCK) ON [MasterAddress].MasterAddressID = [LinkMasterSupplierAddress].MasterAddressID	
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber
	AND			[MasterAddress].SameAsPostal = 1
	
	INSERT INTO @TempAddress
	SELECT		DISTINCT 
				'Payment' [AddressType],
				[MasterAddress].MasterAddressID,
				0 [IsPreferred]
	FROM		[MasterSupplierIdentification] WITH (NOLOCK)
	INNER JOIN	[LinkMasterSupplierAddress] WITH (NOLOCK) ON [LinkMasterSupplierAddress].MasterSupplierID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MasterAddress] WITH (NOLOCK) ON [MasterAddress].MasterAddressID = [LinkMasterSupplierAddress].MasterAddressID	
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber
	AND			[MasterAddress].SameAsPayment = 1

	
	SELECT		DISTINCT 
				[@TempAddress].AddressType,
				[MasterAddress].MasterAddressID,
				ISNULL([MasterAddress].AddressLine1,'') [AddressLine1],
				ISNULL([MasterAddress].AddressLine2,'') [AddressLine2],
				ISNULL([MasterAddress].PostalCode,'') [PostalCode],
				ISNULL([MDCountry].Code,'') [CountryCode],
				ISNULL([MDCountry].Name,'') [Country],
				ISNULL([MDSuburb].Code,'') [SuburbCode],
				ISNULL([MDSuburb].Name,'') [Suburb],
				ISNULL([MDMunicipality].Code,'') [MunicipalityCode],
				ISNULL([MDMunicipality].Name,'') [Municipality],
				ISNULL([MDDistrict].Code,'') [DistrictCode],
				ISNULL([MDDistrict].Name,'') [District],
				ISNULL([MDProvince].Code,'') [ProvinceCode],
				ISNULL([MDProvince].Name,'') [Province],
				ISNULL([MDCity].Code,'') [CityCode],
				ISNULL([MDCity].Name,'') [City],
				[@TempAddress].IsPreferred,
				ISNULL(CASE [MasterAddress].IsActive WHEN 1 THEN 'Active' WHEN 0 THEN 'Inactive' END,'') [Status]
	FROM		@TempAddress
	LEFT JOIN	[MasterAddress] WITH (NOLOCK) ON [MasterAddress].MasterAddressID = [@TempAddress].MasterAddressID
	LEFT JOIN	[MDAddressType] WITH (NOLOCK) ON [MDAddressType].AddressTypeID = [MasterAddress].AddressTypeID
	LEFT JOIN	[MDCity] WITH (NOLOCK) ON [MDCity].CityID = [MasterAddress].CityID
	LEFT JOIN	[MDCountry] WITH (NOLOCK) ON [MDCountry].CountryID = [MasterAddress].CountryID
	LEFT JOIN	[MDProvince] WITH (NOLOCK) ON [MDProvince].ProvinceID = [MasterAddress].ProvinceID
	LEFT JOIN	[MDMunicipality] WITH (NOLOCK) ON [MDMunicipality].MunicipalityID = [MDCity].MunicipalityID
	LEFT JOIN	[MDSuburb] WITH (NOLOCK) ON [MDSuburb].SuburbID = [MasterAddress].SuburbID
	LEFT JOIN	[MDDistrict] WITH (NOLOCK) ON [MDDistrict].DistrictID = [MDMunicipality].DistrictID AND [MDDistrict].ProvinceID = [MDProvince].ProvinceID
GO
