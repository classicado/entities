USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OOSGetMasterOwnershipPercentageDetailsBySupplierNumber]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Nhlamulo Shingange (Refactored)
-- Create date: 2017-03-31
-- Updated:     2025-09-11 (Refactored for readability)
-- Description: Get all supplier ownership percentage details by MasterSupplierNumber
-- Example:     EXEC [OOSGetMasterOwnershipPercentageDetailsBySupplierNumber] 'MAAA0000001'
-- =============================================
CREATE   PROCEDURE [dbo].[OOSGetMasterOwnershipPercentageDetailsBySupplierNumber]
    @MasterSupplierNumber VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    -- Common CTE to avoid repetitive joins and filters
    WITH OwnershipBase AS (
        SELECT 
            mo.MasterOwnershipID,
            mo.OwnershipPercentage,
            mo.EthnicGroupID,
            mo.GenderID,
            mo.SuburbID,
            mo.IDTypeID,
            mde.EventCode AS EthnicCode,
            mdg.EventCode AS GenderCode,
            mds.Rural,
            mds.Township
        FROM MasterOwnership mo
        INNER JOIN LinkMasterSupplierOwnership lso ON lso.MasterOwnershipID = mo.MasterOwnershipID
        INNER JOIN MasterSupplierIdentification msi ON msi.MasterSupplierIdentificationID = lso.MasterSupplierID
        LEFT JOIN MDEthnicGroup mde ON mde.EthnicGroupID = mo.EthnicGroupID
        LEFT JOIN MDGender mdg ON mdg.GenderID = mo.GenderID
        LEFT JOIN MDSuburb mds ON mds.SuburbID = mo.SuburbID
        WHERE 
            msi.SupplierNumber = @MasterSupplierNumber
            AND mo.IsOwner = 1
            AND mo.IsActive = 1
            AND mo.DirectorStatusID = (
                SELECT TOP 1 DirectorStatusID 
                FROM MDDirectorStatus 
                WHERE Code = 'A'
            )
    ),
    
    -- CTE for demographics data
    DemographicsData AS (
        SELECT 
            ob.MasterOwnershipID,
            ob.OwnershipPercentage,
            ob.EthnicCode,
            ob.GenderCode,
            ob.IDTypeID,
            ob.Rural,
            ob.Township,
            mdd.EventCode AS DemographicCode
        FROM OwnershipBase ob
        LEFT JOIN LinkMasterOwnershipDemographics lod ON lod.MasterOwnershipID = ob.MasterOwnershipID
        LEFT JOIN MDDemographics mdd ON mdd.DemographicsID = lod.DemographicsID
    )

    SELECT 
        -- Black Ownership (Black, Indian, Coloured ethnicities)
        (
            SELECT COALESCE(SUM(OwnershipPercentage), 0)
            FROM OwnershipBase
            WHERE EthnicCode IN ('ETHNIC_BLACK', 'ETHNIC_INDIAN', 'ETHNIC_COLOURED')
        ) AS BlackOwnership,

        -- Black Woman Ownership
        (
            SELECT COALESCE(SUM(OwnershipPercentage), 0)
            FROM OwnershipBase
            WHERE EthnicCode IN ('ETHNIC_BLACK', 'ETHNIC_INDIAN', 'ETHNIC_COLOURED')
                AND GenderCode = 'GENDER_FEMALE'
        ) AS BlackWomanOwnership,

        -- Black Youth Ownership
        (
            SELECT COALESCE(SUM(dd.OwnershipPercentage), 0)
            FROM DemographicsData dd
            WHERE dd.EthnicCode IN ('ETHNIC_BLACK', 'ETHNIC_INDIAN', 'ETHNIC_COLOURED')
                AND dd.DemographicCode = 'DEM_YOUTH'
        ) AS BlackYouthOwnership,

        -- Military Veterans (Black ethnicities)
        (
            SELECT COALESCE(SUM(dd.OwnershipPercentage), 0)
            FROM DemographicsData dd
            WHERE dd.EthnicCode IN ('ETHNIC_BLACK', 'ETHNIC_INDIAN', 'ETHNIC_COLOURED')
                AND dd.DemographicCode = 'DEM_MILITARY_VETERANS'
        ) AS BlackMilitaryVeterans,

        -- People with Disability (Black ethnicities)
        (
            SELECT COALESCE(SUM(dd.OwnershipPercentage), 0)
            FROM DemographicsData dd
            WHERE dd.EthnicCode IN ('ETHNIC_BLACK', 'ETHNIC_INDIAN', 'ETHNIC_COLOURED')
                AND dd.DemographicCode = 'DEM_PEOPLE_DISABLED'
        ) AS BlackPeopleWithDisability,

        -- Foreign Ownership Percentage (Non-SA ID types)
        (
            SELECT COALESCE(SUM(OwnershipPercentage), 0)
            FROM OwnershipBase ob
            WHERE ob.IDTypeID IN (
                SELECT IDTypeID 
                FROM MDIDType 
                WHERE Code IN ('005', '002', '003', '008', '009')
            )
        ) AS ForeignOwnershipPercentage,

        -- Owned by People (SA ID type)
        (
            SELECT COALESCE(SUM(OwnershipPercentage), 0)
            FROM OwnershipBase
            WHERE IDTypeID IN (
                SELECT IDTypeID 
                FROM MDIDType 
                WHERE Code = '001'
            )
        ) AS OwnedByPeople,

        -- Owned by Women (SA citizens)
        (
            SELECT COALESCE(SUM(OwnershipPercentage), 0)
            FROM OwnershipBase
            WHERE IDTypeID IN (
                SELECT IDTypeID 
                FROM MDIDType 
                WHERE Code = '001'
            )
                AND GenderCode = 'GENDER_FEMALE'
        ) AS OwnedByWomen,

        -- Owned by Youth (SA citizens)
        (
            SELECT COALESCE(SUM(dd.OwnershipPercentage), 0)
            FROM DemographicsData dd
            WHERE dd.IDTypeID IN (
                SELECT IDTypeID 
                FROM MDIDType 
                WHERE Code = '001'
            )
                AND dd.DemographicCode = 'DEM_YOUTH'
        ) AS OwnedByYouth,

        -- Owned by Disabled (SA citizens)
        (
            SELECT COALESCE(SUM(dd.OwnershipPercentage), 0)
            FROM DemographicsData dd
            WHERE dd.IDTypeID IN (
                SELECT IDTypeID 
                FROM MDIDType 
                WHERE Code = '001'
            )
                AND dd.DemographicCode = 'DEM_PEOPLE_DISABLED'
        ) AS OwnedByDisabled,

        -- Military Veterans (SA citizens)
        (
            SELECT COALESCE(SUM(dd.OwnershipPercentage), 0)
            FROM DemographicsData dd
            WHERE dd.IDTypeID IN (
                SELECT IDTypeID 
                FROM MDIDType 
                WHERE Code = '001'
            )
                AND dd.DemographicCode = 'DEM_MILITARY_VETERANS'
        ) AS MilitaryVeterans,

        -- Owned by Military Veterans (SA citizens)
        (
            SELECT COALESCE(SUM(dd.OwnershipPercentage), 0)
            FROM DemographicsData dd
            WHERE dd.IDTypeID IN (
                SELECT IDTypeID 
                FROM MDIDType 
                WHERE Code = '001'
            )
                AND dd.DemographicCode = 'DEM_MILITARY_VETERANS'
        ) AS OwnedByMilitaryVeterans,

        -- Black Rural or Township Ownership
        (
            SELECT COALESCE(SUM(OwnershipPercentage), 0)
            FROM OwnershipBase
            WHERE EthnicCode IN ('ETHNIC_BLACK', 'ETHNIC_INDIAN', 'ETHNIC_COLOURED')
                AND (Rural = 1 OR Township = 1)
        ) AS BlackRuralOrTownshipOwnership

END
GO
