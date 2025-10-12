USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierMultipleAddress]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO








-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier addresses
-- =============================================

CREATE VIEW [dbo].[vSupplierMultipleAddress]
AS
    WITH RankedAddresses AS (
        SELECT 
            ma.MasterAddressID,
            ma.AddressLine1,
            ma.AddressLine2,
            ma.ProvinceID,
            ma.DistrictID,
            ma.MunicipalityID,
            ma.CityID,
            ma.SuburbID,
            ma.AddressTypeID,
            ma.IsPreferred,
            l.MasterSupplierID,
            msi.SupplierNumber,
            ma.AddressSource,
            ROW_NUMBER() OVER (
                PARTITION BY 
                    ma.IsPreferred,
                  --  ma.AddressTypeID, 
                    msi.SupplierNumber 
                ORDER BY 
					ma.IsActive desc,
                    ma.AddressTypeID ASC,
                    ma.AddressSource ASC
            ) AS RowNum
        FROM 
            LinkMasterSupplierAddress l
        INNER JOIN 
            MasterAddress ma ON ma.MasterAddressID = l.MasterAddressID
        INNER JOIN 
            MasterSupplierIdentification msi ON msi.MasterSupplierIdentificationID = l.MasterSupplierID
        WHERE 
            MSI.IsActive = 1 AND ma.IsPreferred = 1
    )
   
    SELECT 
        MasterAddressID,
        AddressLine1,
        AddressLine2,
        ProvinceID,
        DistrictID,
        MunicipalityID,
        CityID,
        SuburbID,
        AddressTypeID,
        IsPreferred,
        AddressSource,
        MasterSupplierID,
        SupplierNumber,
        RowNum
    FROM 
        RankedAddresses
    WHERE 
        RowNum > 1;





GO
