USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OOSGetMasterAddressDetailsBySupplierNumberV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JEMAINE SHEZI
-- Create date: 2017-03-29
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [OOSGetMasterAddressDetailsBySupplierNumberV2] 'MAAA0000042'
-- =============================================
CREATE PROCEDURE [dbo].[OOSGetMasterAddressDetailsBySupplierNumberV2]
    @MasterSupplierNumber VARCHAR(11)
AS
BEGIN
	SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
    SELECT
		MA.MasterAddressID'AddressID'
		,MA.[IsPreferred]
		,ISNULL(MA.[IsActive], 0) 'IsActive'
		,ISNULL(MAT.[Code], '') 'AddressTypeCode'
		,ISNULL(MA.[AddressLine1], '') 'AddressLine1'
		,ISNULL(MA.[AddressLine2], '') 'AddressLine2'
		,ISNULL(MC.[Code], '') 'CountryCode'
		,ISNULL(MP.[Code], '') 'ProvinceCode'
		,ISNULL(MD.[Code], '') 'DistrictCode'
		,ISNULL(MM.[Code], '') 'MunicipalityCode'
		,ISNULL(MCit.[Code], '') 'CityCode'
		,ISNULL(Msub.[Code], '') 'SuburbCode'
		,ISNULL(MWard.[WardCode], '') 'WardCode'
		,ISNULL(MA.[PostalCode], 0) 'PostalCode'
		,ISNULL(MA.[SameAsPostal], '') 'IsPostalAddress'
		,ISNULL(MA.[SameAsDelivery], 0) 'IsDeliveryAddress'
		,ISNULL(MA.[SameAsPhysical], 0) 'IsPhysicalAddress'
		,ISNULL(MA.[SameAsPayment], 0) 'IsPaymentAddress'
		,'FuturePlaceHolder' AS 'Field1'
		,'FuturePlaceHolder' AS 'Field2'
		,'FuturePlaceHolder' AS 'Field3'
		,ISNULL(MA.[CreatedDate], '') 'CreatedDate'
		,ISNULL(MA.[EditDate], '') 'EditDate'
		,MA.AddressSource
    FROM
        [dbo].[MasterAddress] MA WITH (NOLOCK)
    INNER JOIN [dbo].[LinkMasterSupplierAddress] LMA WITH (NOLOCK) ON LMA.[MasterAddressID] = MA.[MasterAddressID]
	INNER JOIN [MasterSupplierIdentification] MSI WITH (NOLOCK) ON LMA.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MDAddressType] MAT WITH (NOLOCK) ON MA.[AddressTypeID] = MAT.[AddressTypeID]
	LEFT JOIN [dbo].[MDCountry] MC WITH (NOLOCK) ON MA.[CountryID] = MC.[CountryID]
    LEFT JOIN [dbo].[MDProvince] MP WITH (NOLOCK) ON MA.[ProvinceID] = MP.[ProvinceID]
    LEFT JOIN [dbo].[MDDistrict] MD WITH (NOLOCK) ON MA.[DistrictID] = MD.[DistrictID]
    LEFT JOIN [dbo].[MDMunicipality] MM WITH (NOLOCK) ON MA.[MunicipalityID] = MM.[MunicipalityID]
    LEFT JOIN [dbo].[MDCity] MCit WITH (NOLOCK) ON MA.[CityID] = MCit.[CityID]
    LEFT JOIN [dbo].[MDSuburb] Msub WITH (NOLOCK) ON MA.[SuburbID] = Msub.[SuburbID]
    LEFT JOIN [dbo].[MDWard] Mward WITH (NOLOCK) ON MA.[WardID] = Mward.[WardID]
    WHERE
        MSI.[SupplierNumber] = @MasterSupplierNumber;
END
GO
