USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubsetAddress]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date: 2015-10-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [GetBulkFileSubsetAddress] 'MAAA0000059'
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileSubsetAddress]
    @MasterSupplierNumber VARCHAR(11)
AS
BEGIN
	SET NOCOUNT ON;
		SET Transaction Isolation Level Read Uncommitted;

    SELECT
		MA.MasterAddressID
		,MA.MasterAddressID [AddressID]
       ,MA.[IsPreferred]
       ,ISNULL(MAT.[Code], '') [AddressTypeCode]
       ,ISNULL(MAT.[Name], '') [AddressTypeName]
       ,ISNULL(MA.[AddressLine1], '') [AddressLine1]
       ,ISNULL(MA.[AddressLine2], '') [AddressLine2]
       ,ISNULL(MC.[Code], '') [CountryCode]
       ,ISNULL(MC.[Name], '') [CountryName]
       ,ISNULL(MP.[Code], '') [ProvinceCode]
       ,ISNULL(MP.[Name], '') [ProvinceName]
       ,ISNULL(MD.[Code], '') [DistrictCode]
       ,ISNULL(MD.[Name], '') [DistrictName]
       ,ISNULL(MM.[Code], '') [MunicipalityCode]
       ,ISNULL(MM.[Name], '') [MunicipalityName]
       ,ISNULL(MCit.[Code], '') [CityCode]
       ,ISNULL(MCit.[Name], '') [CityName]
       ,ISNULL(Msub.[Code], '') [SuburbCode]
       ,ISNULL(Msub.[Name], '') [SuburbName]
       ,ISNULL(MWard.[WardCode], '') [WardCode]
	   ,ISNULL(MWard.[Code], '') [WardName]
       , Case when ma.countryid = 249 
                then Right('0000'+ cast(ma.[PostalCode] as varchar(4)),4) 
              else  
                NULL 
              END AS   [PostalCode]  
       ,ISNULL(MA.[SameAsPostal], '') [IsPostalAddress]
       ,ISNULL(MA.[SameAsDelivery], 0) [IsDeliveryAddress]
       ,ISNULL(MA.[SameAsPhysical], 0) [IsPhysicalAddress]
       ,ISNULL(MA.[SameAsPayment], 0) [IsPaymentAddress]
	   ,ISNULL(MA.[IsActive], 0) [IsActive]
	   ,ISNULL(   CONVERT(varchar,MA.[CreatedDate],126) , '') [CreatedDate]
       ,ISNULL(   CONVERT(varchar,MA.[EditDate],126) , '') [EditDate]  
	   		,'FuturePlaceHolder' AS 'Field1'
		,'FuturePlaceHolder' AS 'Field2'
		,'FuturePlaceHolder' AS 'Field3'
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
