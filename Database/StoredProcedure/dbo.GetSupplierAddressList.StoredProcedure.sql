USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierAddressList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
CREATE       PROCEDURE [dbo].[GetSupplierAddressList]
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    DECLARE @AddressList TABLE 
        ([RequestAddressID] INT
        ,[MasterAddressID] INT
        ,[AddressTypeID] INT
        ,[ProvinceID] INT
        ,[DistrictID] INT
        ,[WardID] INT
        ,[EditUserID] INT
        ,[IsPreferred] BIT
        ,[IsActive] BIT
        ,[SameAsPostal] BIT
        ,[SameAsPayment] BIT
        ,[SameAsPhysical] BIT
        ,[SameAsDelivery] BIT
        ,[AddressType] VARCHAR(50)
        ,[AddressLine1] VARCHAR(50)
        ,[AddressLine2] VARCHAR(250)
        ,[Country] VARCHAR(50)
        ,[CountryCode] VARCHAR(10)
        ,[Suburb] VARCHAR(50)
        ,[Province] VARCHAR(50)
,[District] VARCHAR(50)
        ,[Municipality] VARCHAR(50)
        ,[City] VARCHAR(50)
        ,[WardCode] VARCHAR(14)
        ,[RequestStatus] VARCHAR(50)
        ,[DetailStatus]  VARCHAR(50)
        ,[PostalCode] VARCHAR(4)
        ,IsPOAAttached BIT
        ,AddressSource VARCHAR(250)
        
        
       ,IsDeskVerified BIT 
       --,IsPOAAttached BIT 
       ,IsThirdPartyVerified BIT
       ,IsSiteVisitVerified BIT     
        
        ,PassedValidationCount INT
        ,FailedValidationCount INT
        ,ActivePOAFileCount INT
        );

    INSERT INTO @AddressList
    SELECT 
         B.[RequestAddressID]
        ,ISNULL(B.[MasterAddressID], 0) [MasterAddressID]
        ,F.[AddressTypeID]
        ,B.[ProvinceID]
        ,B.[DistrictID]
        ,B.[WardID]
        ,B.[EditUserID]
        ,B.[IsPreferred]
        ,ISNULL(B.[IsActive], 0) [IsActive]
        ,ISNULL(B.[SameAsPostal], 0) [SameAsPostal]
        ,ISNULL(B.[SameAsPayment], 0) [SameAsPayment]
        ,ISNULL(B.[SameAsPhysical], 0) [SameAsPhysical]
        ,ISNULL(B.[SameAsDelivery], 0) [SameAsDelivery]
        ,F.[Name] [AddressType]
        ,B.[AddressLine1]
        ,B.[AddressLine2]
        ,CASE WHEN B.[CountryID] = 0 THEN 'N/A' ELSE G.[Name] END AS [Country]
        ,CASE WHEN B.[CountryID] = 0 THEN 'N/A' ELSE G.[Code] END AS [CountryCode]
        ,CASE WHEN B.[SuburbID] = 0 THEN 'N/A' ELSE H.[Name] END [Suburb]
        ,CASE WHEN B.[ProvinceID] = 0 THEN 'N/A' ELSE I.[Name] END [Province]
,CASE WHEN B.DistrictID = 0 THEN 'N/A' ELSE DD.Name END District
        ,CASE WHEN B.[MunicipalityID] = 0 THEN 'N/A' ELSE J.[Name] END [Municipality]
        ,CASE WHEN B.[City] = 0 THEN 'N/A' ELSE K.[Name] END [City]
        ,CASE WHEN B.[WardID] = 0 THEN 'N/A' ELSE L.[WardCode] END [WardCode]
        ,M.[Name] [RequestStatus]
        ,N.[Name] [DetailStatus]
        ,B.[PostalCode]

        ,CASE 
            WHEN ISNULL(B.[IsActive], 0) = 0 THEN 1 
            ELSE 
                (
                    (SELECT COUNT(1) 
                     FROM RequestAddressPOAFile poa 
                     WHERE poa.RequestAddressID = B.[RequestAddressID]) +
                    (SELECT COUNT(1) 
                     FROM MasterAddressPOAFile ff 
                     WHERE ff.MasterAddressID = B.[MasterAddressID] 
                     AND ff.Deleted = 0 
                     AND B.[MasterAddressID] <> 0)
                )
        END AS [IsPOAAttached]
        ,B.AddressSource


        , 
                (
                    (SELECT COUNT(1) 
                     FROM RequestAddressPOAFile poa 
                     WHERE poa.RequestAddressID = B.[RequestAddressID]  AND poa.IsDeskValidated = 1 AND poa.MDValidationStatusID = 1 
                     ) +
                    (SELECT COUNT(1) 
                     FROM MasterAddressPOAFile ff 
                     WHERE ff.MasterAddressID = B.[MasterAddressID] AND ff.Deleted = 0 AND B.[MasterAddressID] <> 0 AND ff.IsDeskValidated = 1 AND ff.MDValidationStatusID = 1 
                     AND ff.IsActive = 1 
                     )
                )
          AS IsDeskVerified   
 
       ,0 as IsThirdPartyVerified  
       ,0 as IsSiteVisitVerified  

 
        ,  (
                    (SELECT COUNT(1) 
                     FROM RequestAddressPOAFile poa 
                     WHERE poa.RequestAddressID = B.[RequestAddressID]  AND poa.IsDeskValidated = 1 AND poa.MDValidationStatusID = 2 
                     ) +
                    (SELECT COUNT(1) 
                     FROM MasterAddressPOAFile ff 
                     WHERE ff.MasterAddressID = B.[MasterAddressID] AND ff.Deleted = 0 AND B.[MasterAddressID] <> 0 AND ff.IsDeskValidated = 1 AND ff.MDValidationStatusID = 2 
                     )
           ) AS PassedValidationCount 

         
        ,  (
                    (SELECT COUNT(1) 
                     FROM RequestAddressPOAFile poa 
                     WHERE poa.RequestAddressID = B.[RequestAddressID]  AND poa.IsDeskValidated = 1 AND poa.MDValidationStatusID = 3
                     ) +
                    (SELECT COUNT(1) 
                     FROM MasterAddressPOAFile ff 
                     WHERE ff.MasterAddressID = B.[MasterAddressID] AND ff.Deleted = 0 AND B.[MasterAddressID] <> 0 AND ff.IsDeskValidated = 1 AND ff.MDValidationStatusID = 3 
                     )
           )
             AS FailedValidationCount 
         
        ,  (
                    (SELECT COUNT(1) 
                     FROM RequestAddressPOAFile poa 
                     WHERE poa.RequestAddressID = B.[RequestAddressID] AND poa.IsActive = 1
                     ) +
                    (SELECT COUNT(1) 
                     FROM MasterAddressPOAFile ff 
                     WHERE ff.MasterAddressID = B.[MasterAddressID] AND ff.Deleted = 0 AND B.[MasterAddressID] <> 0 AND ff.IsActive = 1
                     )
           )
             AS ActivePOAFileCount

    FROM [dbo].[LinkRequestSupplierAddress] A
    INNER JOIN [dbo].[RequestAddress] B ON B.[RequestAddressID] = A.[RequestAddressID]
    INNER JOIN [dbo].[LinkRequestAddress] C ON C.[RequestAddressID] = B.[RequestAddressID]
    INNER JOIN [dbo].[RequestDetail] D ON D.[RequestDetailID] = C.[RequestDetailID]
                                            AND D.[RequestStateID] <> 5 --Not Closed
    INNER JOIN [dbo].[Request] E ON E.[RequestID] = D.[RequestID]
                                    AND E.[RequestStateID] <> 5 --Not Closed
    INNER JOIN [dbo].[MDRequestState] M ON M.[RequestStateID] = E.[RequestStateID]
                                    AND M.[RequestStateID] <> 5 --Not Closed
    INNER JOIN [dbo].[MDRequestState] N ON N.[RequestStateID] = E.[RequestStateID]
                                    AND N.[RequestStateID] <> 5 --Not Closed
    INNER JOIN [dbo].[MDAddressType] F ON F.[AddressTypeID] = B.[AddressTypeID]
    INNER JOIN [dbo].[MDCountry] G ON G.[CountryID] = B.[CountryID]
    LEFT JOIN [dbo].[MDSuburb] H ON H.[SuburbID] = B.[SuburbID]
    LEFT JOIN [dbo].[MDProvince] I ON I.[ProvinceID] = B.[ProvinceID]
LEFT JOIN [dbo].MDDistrict DD ON Dd.DistrictID = B.DistrictID
    LEFT JOIN [dbo].[MDMunicipality] J ON J.[MunicipalityID] = B.[MunicipalityID]
    LEFT JOIN [dbo].[MDCity] K ON K.[CityID] = B.[City]
    LEFT JOIN [dbo].[MDWard] L ON L.[WardID] = B.[WardID]
    WHERE 
        A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
        
     INSERT INTO @AddressList
     SELECT 
        '' [RequestAddressID]
        ,A.[MasterAddressID]
        ,C.[AddressTypeID]
        ,B.[ProvinceID]
        ,B.[DistrictID]
        ,B.[WardID]
        ,B.[EditUserID]
        ,B.[IsPreferred]
        ,ISNULL(B.[IsActive], 0) [IsActive]
        ,ISNULL(B.[SameAsPostal], 0) [SameAsPostal]
        ,ISNULL(B.[SameAsPayment], 0) [SameAsPayment]
        ,ISNULL(B.[SameAsPhysical], 0) [SameAsPhysical]
        ,ISNULL(B.[SameAsDelivery], 0) [SameAsDelivery]
        ,C.[Name] [AddressType]
        ,B.[AddressLine1]
        ,B.[AddressLine2]
        ,CASE WHEN B.[CountryID] = 0 THEN 'N/A' ELSE D.[Name] END AS [Country]
        ,CASE WHEN B.[CountryID] = 0 THEN 'N/A' ELSE D.[Code] END AS [CountryCode]
        ,CASE WHEN B.[SuburbID] = 0 THEN 'N/A' ELSE E.[Name] END [Suburb]
        ,CASE WHEN B.[ProvinceID] = 0 THEN 'N/A' ELSE F.[Name] END [Province]
,CASE WHEN B.DistrictID = 0 THEN 'N/A' ELSE F.[Name] END [District]
        ,CASE WHEN B.[MunicipalityID] = 0 THEN 'N/A' ELSE G.[Name] END [Municipality]
        ,CASE WHEN B.[CityID] = 0 THEN 'N/A' ELSE H.[Name] END [City]
        ,CASE WHEN B.[WardID] = 0 THEN 'N/A' ELSE I.[WardCode] END [WardCode]
        ,'' [RequestStatus]
        ,CASE WHEN B.[IsActive] = 1 THEN 'Active' ELSE 'Inactive' END [DetailStatus]
        ,B.[PostalCode]

       , CASE 
            WHEN ISNULL(B.[IsActive], 0) = 0 THEN 1
            ELSE 
                (SELECT COUNT(1) FROM MasterAddressPOAFile poa WHERE poa.MasterAddressID = B.[MasterAddressID] AND POA.Deleted = 0)
        END AS [IsPOAAttached]
        ,B.AddressSource


        , 
            (SELECT COUNT(1) FROM MasterAddressPOAFile poa 
                WHERE poa.MasterAddressID = B.[MasterAddressID] 
                    AND POA.Deleted = 0
                    AND poa.IsDeskValidated = 1 
                    AND poa.MDValidationStatusID = 2 
                    AND poa.IsActive = 1  
            ) AS IsDeskVerified   
  
       ,0 as IsThirdPartyVerified  
       ,0 as IsSiteVisitVerified  
 
        ,(SELECT COUNT(1) FROM MasterAddressPOAFile poa 
            WHERE poa.MasterAddressID = B.[MasterAddressID] 
                AND POA.Deleted = 0
                AND poa.IsDeskValidated = 1 
                AND poa.MDValidationStatusID = 2  
        ) AS PassedValidationCount 

         
         , (SELECT COUNT(1) FROM MasterAddressPOAFile poa 
            WHERE poa.MasterAddressID = B.[MasterAddressID] 
                AND POA.Deleted = 0
                AND poa.IsDeskValidated = 1 
                AND poa.MDValidationStatusID = 3  
        ) AS FailedValidationCount  

         , (SELECT COUNT(1) FROM MasterAddressPOAFile poa 
            WHERE poa.MasterAddressID = B.[MasterAddressID] 
                AND POA.Deleted = 0 
                AND poa.[IsActive] = 1
        ) AS ActivePOAFileCount  

     FROM [dbo].[LinkMasterSupplierAddress] A
     INNER JOIN [dbo].[MasterAddress] B ON B.[MasterAddressID] = A.[MasterAddressID]
     INNER JOIN [dbo].[MDAddressType] C ON C.[AddressTypeID] = B.[AddressTypeID]
     INNER JOIN [dbo].[MDCountry] D ON D.[CountryID] = B.[CountryID]
     LEFT JOIN [dbo].[MDSuburb] E ON E.[SuburbID] = B.[SuburbID]
     LEFT JOIN [dbo].[MDProvince] F ON F.[ProvinceID] = B.[ProvinceID]
LEFT JOIN [dbo].[MDDistrict] DD ON DD.DistrictID = B.DistrictID
     LEFT JOIN [dbo].[MDMunicipality] G ON G.[MunicipalityID] = B.[MunicipalityID]
     LEFT JOIN [dbo].[MDCity] H ON H.[CityID] = B.[CityID]
     LEFT JOIN [dbo].[MDWard] I ON I.[WardID] = B.[WardID]
     LEFT JOIN @AddressList J ON J.[MasterAddressID] = B.[MasterAddressID]
     WHERE 
        [MasterSupplierID] = @MasterSupplierID
        AND J.[MasterAddressID] IS NULL;
        
    SELECT 
        [RequestAddressID]
       ,[MasterAddressID]
       ,[AddressTypeID]
       ,[ProvinceID]
       ,[DistrictID]
       ,[WardID]
       ,[EditUserID]
       ,[IsPreferred]
       ,[IsActive]
       ,[SameAsPostal]
       ,[SameAsPayment]
       ,[SameAsPhysical]
       ,[SameAsDelivery]
       ,[AddressType]
       ,[AddressLine1]
       ,[AddressLine2]
       ,[Country]
       ,[CountryCode]
       ,[Suburb]
       ,[Province]
       ,[District]
       ,[Municipality]
       ,[City]
       ,[WardCode]
       ,[RequestStatus]
       ,[DetailStatus] 
       ,[PostalCode]
       
       ,[AddressSource] 
       , IsDeskVerified
       ,IsPOAAttached 
       , IsThirdPartyVerified
       , IsSiteVisitVerified
 
        ,PassedValidationCount
        ,FailedValidationCount
        ,ActivePOAFileCount
    FROM @AddressList;

END
GO
