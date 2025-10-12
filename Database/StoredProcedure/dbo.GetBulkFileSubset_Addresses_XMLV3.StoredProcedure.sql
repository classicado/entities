USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_Addresses_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- exec GetBulkFileSubset_Addresses_XMLV3 'MAAA0000394'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_Addresses_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
 
  SELECT
                         ma.MasterAddressID [AddressID]
                        ,CASE WHEN ma.[IsPreferred]=1 THEN 'true' WHEN ma.[IsPreferred]= 0  THEN 'false' END AS [IsPreferred]
                       ,CASE WHEN ma.[IsActive]= 0 THEN 'false' WHEN ma.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419 -- v2 2017-01-14 - not sure why this was not there but added back in
                        ,mdat.[Code] [AddressTypeCode]
                        --,mdat.[Name] [AddressTypeName] -- v2 2017-01-14
                        ,ma.[AddressLine1]
                        ,ma.[AddressLine2]
                        ,mdc.[Code] [CountryCode]
                        --,mdc.[Name] [CountryName] -- v2 2017-01-14
                        ,mdp.[Code] [ProvinceCode]
                        --,mdp.[Name] [ProvinceName] -- v2 2017-01-14
                        ,mdd.[Code] [DistrictCode]
                        --,mdd.[Name] [DistrictName] -- v2 2017-01-14
                        ,mdm.[Code] [MunicipalityCode]
                        --,mdm.[Name] [MunicipalityName] -- v2 2017-01-14
                        ,mdcy.[Code] [CityCode]
                        --,mdcy.[Name] [CityName] -- v2 2017-01-14
                        ,mds.[Code] [SuburbCode]
                        --,mds.[Name] [SuburbName] -- v2 2017-01-14
                        --,mdw.[Code] [WardCode]
                        ,mdw.[WardCode] [WardCode]
                        --,mdw.[Code] [WardName] -- v2 2017-01-14
                        ,Case when ma.countryid = 249 
                        then Right('0000'+ cast(ma.[PostalCode] as varchar(4)),4) 
                        else  NULL END AS   [PostalCode] 
                        ,CASE WHEN ma.[SameAsPostal] = 1 THEN 'true' WHEN ma.[SameAsPostal]= 0 THEN 'false' END AS [IsPostalAddress] 
                        ,CASE WHEN ma.[SameAsDelivery] =1 THEN 'true'  WHEN ma.[SameAsDelivery]= 0 THEN 'false' END AS [IsDeliveryAddress]
                        ,CASE WHEN ma.[SameAsPhysical] = 1 THEN 'true' WHEN ma.[SameAsPhysical] = 0 THEN 'false' END AS [IsPhysicalAddress]
                        ,CASE WHEN ma.[SameAsPayment]= 1 THEN 'true' WHEN ma.[SameAsPayment]= 0 THEN 'false' END AS [IsPaymentAddress]
						,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
						,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
						,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
                        ,ma.CreatedDate
                        ,ma.[EditDate] 
                     FROM
                           [dbo].[MasterAddress] ma WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierAddress] lmsa   WITH (NOLOCK) ON lmsa.[MasterSupplierID] = @MasterSupplierIdentificationID
                                                                                                         AND lmsa.[MasterAddressID] = ma.[MasterAddressID]
                     INNER JOIN [dbo].[MDAddressType] mdat   WITH (NOLOCK) ON mdat.[AddressTypeID] = ma.[AddressTypeID]
                     INNER JOIN [dbo].[MDCountry] mdc   WITH (NOLOCK) ON mdc.[CountryID] = ma.[CountryID]
                     LEFT JOIN [dbo].[MDProvince] mdp   WITH (NOLOCK) ON mdp.[ProvinceID] = ma.[ProvinceID]
                     LEFT JOIN [dbo].[MDDistrict] mdd   WITH (NOLOCK) ON mdd.[DistrictID] = ma.[DistrictID]
                     LEFT JOIN [dbo].[MDMunicipality] mdm   WITH (NOLOCK) ON mdm.[MunicipalityID] = ma.[MunicipalityID]
                     LEFT JOIN [dbo].[MDCity] mdcy   WITH (NOLOCK) ON mdcy.[CityID] = ma.[CityID]
                     LEFT JOIN [dbo].[MDSuburb] mds   WITH (NOLOCK) ON mds.[SuburbID] = ma.[SuburbID]
                     LEFT JOIN [dbo].[MDWard] mdw   WITH (NOLOCK) ON mdw.[WardID] = ma.[WardID]
                   
                     FOR XML PATH('Address'), ROOT ('Addresses'),  ELEMENTS XSINIL, TYPE
    
 ) as COL_XML
 
END

GO
