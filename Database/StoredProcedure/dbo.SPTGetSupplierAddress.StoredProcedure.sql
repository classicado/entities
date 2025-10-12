USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetSupplierAddress]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-10-26
-- Description:	Get Suppliers for linked user for support tool
-- Usage:		EXEC dbo.[SPTGetSupplierAddress] 'RAAA0000012'
-- =============================================
CREATE PROCEDURE [dbo].[SPTGetSupplierAddress]
    @SupplierNumber VARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    DECLARE @SupplierIndicator VARCHAR(1);
    SET @SupplierIndicator = LEFT(@SupplierNumber, 1);
  
    IF (@SupplierIndicator) = 'R'
        BEGIN
            DECLARE @RequestSupplierIdentificationID INT;
			SET @RequestSupplierIdentificationID = (SELECT [RequestSupplierIdentificationID] FROM [dbo].[RequestSupplierIdentification] WHERE [SupplierRequestNumber] = @SupplierNumber);
		
            SELECT
                D.[Name] [Country]
                ,E.[Name] [Province]
                ,F.[Name] [City]
                ,C.[AddressLine1]
                ,C.[AddressLine2]
            FROM [dbo].[LinkRequestSupplierAddress] B WITH (NOLOCK)
            INNER JOIN [dbo].[RequestAddress] C WITH (NOLOCK) ON C.[RequestAddressID] = B.[RequestAddressID]
                                                            AND C.[IsPreferred] = 1
            INNER JOIN [dbo].[MDCountry] D ON D.[CountryID] = C.[CountryID]
            LEFT JOIN [dbo].[MDProvince] E ON E.[ProvinceID] = C.[ProvinceID]
            LEFT JOIN [dbo].[MDCity] F ON F.[CityID] = C.[City]
            WHERE
                B.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
        END
    IF (@SupplierIndicator) = 'M'
        BEGIN
            DECLARE @MasterSupplierIdentificationID INT;
            SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WHERE [SupplierNumber] = @SupplierNumber);

            SELECT
                C.[Name] [Country]
                ,D.[Name] [Province]
                ,E.[Name] [City]
                ,B.[AddressLine1]
                ,B.[AddressLine2]
            FROM
                [dbo].[LinkMasterSupplierAddress] A WITH (NOLOCK)
            INNER JOIN [dbo].[MasterAddress] B WITH (NOLOCK) ON B.[MasterAddressID] = A.[MasterAddressID]
                                                            AND B.[IsPreferred] = 1
            INNER JOIN [dbo].[MDCountry] C WITH (NOLOCK) ON C.[CountryID] = B.[CountryID]
            LEFT JOIN [dbo].[MDProvince] D WITH (NOLOCK) ON D.[ProvinceID] = B.[ProvinceID]
            LEFT JOIN [dbo].[MDCity] E WITH (NOLOCK) ON E.[CityID] = B.[CityID]
            WHERE
                A.[MasterSupplierID] = @MasterSupplierIdentificationID
        END
END
GO
