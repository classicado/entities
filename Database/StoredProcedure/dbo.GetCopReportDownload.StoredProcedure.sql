USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCopReportDownload]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetCopReportDownload]

AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    -- Declare the results table variable
    DECLARE @Results TABLE (
        SupplierNumber VARCHAR(20),
        ProvinceName NVARCHAR(255),
        DistrictName NVARCHAR(255),
        MunicipalityName NVARCHAR(255),
        CityName NVARCHAR(255),
        SuburbName NVARCHAR(255),
        AnnualTurnover NVARCHAR(255),
        COPBasedOnBBBEE NVARCHAR(255),
		BBBEE_Status INT,
        BBBEE_BlackOwnership DECIMAL(18,2),
        BBBEE_BlackWomanOwnership DECIMAL(18,2),
        BBBEE_BlackYouth DECIMAL(18,2),
        BBBEE_BlackUnemployed DECIMAL(18,2),
        BBBEE_BlackDisabled DECIMAL(18,2),
        BBBEE_BlackMilitaryVeterans DECIMAL(18,2),
        BBBEE_BlackRuralOrTownship DECIMAL(18,2),
        BlackOwnership DECIMAL(18,2),
        BlackWomenOwnership DECIMAL(18,2),
        BlackYouthOwnership DECIMAL(18,2),
        BlackDisabledOwnership DECIMAL(18,2),
        BlackMilitaryVeteransOwnership DECIMAL(18,2),
        BlackRuralOrTownshipOwnership DECIMAL(18,2),
        OwnedByPeople DECIMAL(18,2),
        OwnedByWomen DECIMAL(18,2),
        OwnedByYouth DECIMAL(18,2),
        OwnedByDisabled DECIMAL(18,2),
        OwnedByMilitaryVeterans DECIMAL(18,2),
        OwnedByRuralTownship DECIMAL(18,2),
        OwnedByForeign DECIMAL(18,2)
    );



    -- CTE to gather all necessary data for each SupplierNumber
     WITH SupplierData AS (
      
        SELECT 
            MSI.SupplierNumber,
			ISNULL(MASTERADDRESSSUB.ProvinceName, 'Not provided') AS ProvinceName,
			ISNULL(MASTERADDRESSSUB.DistrictName, 'Not provided') AS DistrictName,
			ISNULL(MASTERADDRESSSUB.MunicipalityName, 'Not provided') AS MunicipalityName,
			ISNULL(MASTERADDRESSSUB.CityName, 'Not provided') AS CityName,
			ISNULL(MASTERADDRESSSUB.SuburbName, 'Not provided') AS SuburbName,
            MBET.[Name] AS AnnualTurnover,
            'B-BBEE and Ownership' AS COPBasedOnBBBEE,
			ISNULL(MBEE.BBBEEStatusLevelOfContributorID, 0) AS BBBEE_Status,
			ISNULL(SUM(MBEE.BlackOwnership), 0.00) AS BBBEE_BlackOwnership,
			ISNULL(SUM(MBEE.BlackWomanOwnership), 0.00) AS BBBEE_BlackWomanOwnership,
			ISNULL(SUM(MBEE.BlackYouth), 0.00) AS BBBEE_BlackYouth,
			ISNULL(SUM(MBEE.BlackUnemployed), 0.00) AS BBBEE_BlackUnemployed,
			ISNULL(SUM(MBEE.BlackDisabled), 0.00) AS BBBEE_BlackDisabled,
			ISNULL(SUM(MBEE.BlackMilitaryVeterans), 0.00) AS BBBEE_BlackMilitaryVeterans,
			ISNULL(SUM(MBEE.BlackLivingInRuralAreas + MBEE.BlackLivingInTownships), 0.00) AS BBBEE_BlackRuralOrTownship,

            (SELECT COALESCE(SUM(mo.OwnershipPercentage), 0.00)
             FROM MASterOwnership MO  WITH (NOLOCK)
             LEFT JOIN MDDirectorType  DT WITH (NOLOCK) ON dt.DirectorTypeID = mo.DirectorTypeID
             LEFT JOIN MDCountry MC WITH (NOLOCK) ON MC.CountryID = mo.CountryID
             LEFT JOIN MDIDType MDT WITH (NOLOCK) ON MDT.IDTypeID = MO.IDTypeID
             LEFT JOIN MDDirectorStatus MDS WITH (NOLOCK) ON MDS.DirectorStatusID = MO.DirectorStatusID
             LEFT JOIN LINkMASterSupplierOwnership LMO WITH (NOLOCK) ON MO.MASterOwnershipID = LMO.MASterOwnershipID 
             LEFT JOIN MDGender MDGEN WITH (NOLOCK) ON MDGEN.GenderID = MO.GenderID
             LEFT JOIN MDEthnicGroup MDETH WITH (NOLOCK) ON MDETH.EthnicGroupID = MO.EthnicGroupID
             LEFT JOIN LINkRequestOwnershipDemographics LMS WITH (NOLOCK) ON LMS.RequestOwnershipID = MO.MASterOwnershipID
             WHERE LMO.MASterSupplierID = MSI.MASterSupplierIdentificationID
	
              AND MDETH.Code IN ('B','I','C')
              AND MO.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackOwnership,

            (SELECT COALESCE(SUM(mo.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo WITH (NOLOCK)
             LEFT JOIN MDDirectorType DT WITH (NOLOCK) ON dt.DirectorTypeID = mo.DirectorTypeID
             LEFT JOIN MDCountry MC WITH (NOLOCK) ON MC.CountryID = mo.CountryID
             LEFT JOIN MDIDType MDT WITH (NOLOCK) ON MDT.IDTypeID = mo.IDTypeID
             LEFT JOIN MDDirectorStatus MDS WITH (NOLOCK) ON MDS.DirectorStatusID = mo.DirectorStatusID
             LEFT JOIN LINkMASterSupplierOwnership LMO WITH (NOLOCK) ON mo.MASterOwnershipID = LMO.MASterOwnershipID 
             LEFT JOIN MDGender MDGEN WITH (NOLOCK) ON MDGEN.GenderID = mo.GenderID
             LEFT JOIN MDEthnicGroup MDETH WITH (NOLOCK) ON MDETH.EthnicGroupID = mo.EthnicGroupID
             LEFT JOIN LINkRequestOwnershipDemographics LMS WITH (NOLOCK) ON LMS.RequestOwnershipID = mo.MASterOwnershipID
             WHERE LMO.MASterSupplierID = MSI.MASterSupplierIdentificationID
              
              AND MDGEN.Code = 'F'
              AND MDETH.Code IN ('B','I','C')
              AND MO.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackWomenOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
           
             AND mo1.IsOwner = 1
             AND MDD.EventCode IN ('DEM_YOUTH')
             AND mde.EventCode IN ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackYouthOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
          
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackDisabledOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1  WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
         
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
             AND mde.EventCode IN ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackMilitaryVeteransOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             --LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             INNER JOIN MDSuburb mds WITH (NOLOCK) ON mds.SuburbID = mo1.SuburbID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
             
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.IDTypeID = 1
             AND (mds.Rural = 1 OR mds.Township = 1)
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND mde.EventCode IN ('ETHNIC_BLACK','ETHNIC_INDIAN','ETHNIC_COLOURED')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS BlackRuralOrTownshipOwnership,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             --LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
  
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('001'))
            ) AS OwnedByPeople,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK)  ON mde.EthnicGroupID = mo1.EthnicGroupID
             --LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             INNER JOIN MASterOwnership MO WITH (NOLOCK) ON MO.MASterOwnershipID = lo1.MASterOwnershipID
             INNER JOIN MDGender MDG WITH (NOLOCK) ON  MDG.GenderID = MO.GenderID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
        
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDG.EventCode = 'GENDER_FEMALE'
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('001'))
            ) AS OwnedByWoman,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
            
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_YOUTH')
            ) AS OwnedByYouth,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1
             INNER JOIN LINkMASterSupplierOwnership lo1 ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
             
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_PEOPLE_DISABLED')
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('001'))
            ) AS OwnedByDisabled,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1
             INNER JOIN LINkMASterSupplierOwnership lo1 ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             INNER JOIN LINkMASterOwnershipDemographics lod1 ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD ON MDD.DemographicsID = lod1.DemographicsID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
         
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND MDD.EventCode IN ('DEM_MILITARY_VETERANS')
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('001'))
            ) AS OwnedByMilitaryVeterans,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             --LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             INNER JOIN MDSuburb mds WITH (NOLOCK) ON mds.SuburbID = mo1.SuburbID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
      
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.IDTypeID = 1
             AND (mds.Rural = 1 OR mds.Township = 1)
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND mo1.IDTypeID NOT IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS OwnedByRuralOrTownship,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN LINkMASterOwnershipDemographics lod1 WITH (NOLOCK) ON lod1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK) ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MDDemographics MDD WITH (NOLOCK) ON MDD.DemographicsID = lod1.DemographicsID
             LEFT JOIN MDIDType MDI WITH (NOLOCK) ON MDI.IDTypeID = mo1.IDTypeID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 

             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS OwnedByForeign

		FROM MASterSupplierIdentification MSI WITH (NOLOCK)
       
        INNER JOIN MASterSupplierDetail MSD WITH (NOLOCK) ON MSD.MASterSupplierIdentificationID = MSI.MASterSupplierIdentificationID AND MSI.IsActive = 1
        INNER JOIN MDBBBEETotalAnnualTurnover MBET WITH (NOLOCK) ON MSD.TotalAnnualTurnoverID = MBET.TotalAnnualTurnoverID
        LEFT OUTER JOIN LINkMasterSupplierBBBEEDetails LMSB WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = LMSB.MasterSupplierIdentificationID 
        LEFT OUTER JOIN MasterBBBEEDetails MBEE WITH (NOLOCK) ON LMSB.MasterBBBEEDetailsID = MBEE.MasterBBBEEDetailsID 
        OUTER APPLY (
            SELECT TOP 1
                P.Name AS ProvinceName,
                D.Name AS DistrictName,
                M.Name AS MunicipalityName,
                CI.Name AS CityName,
                S.Name AS SuburbName
            FROM LINkMASterSupplierAddress LA WITH (NOLOCK)
            INNER JOIN MASterAddress MA WITH (NOLOCK) ON MA.MASterAddressID = LA.MASterAddressID
            INNER JOIN MDProvINce P WITH (NOLOCK) ON MA.ProvINceID = P.ProvINceID 
            INNER JOIN MDDistrict D  WITH (NOLOCK) ON MA.DistrictID = D.DistrictID 
            INNER JOIN MDMunicipality M WITH (NOLOCK) ON MA.MunicipalityID = M.MunicipalityID
            INNER JOIN MDCity CI WITH (NOLOCK) ON MA.CityID = CI.CityID
            INNER JOIN MDSuburb S WITH (NOLOCK) ON MA.SuburbID = S.SuburbID 
            WHERE LA.MASterSupplierID = MSI.MASterSupplierIdentificationID 
            AND MA.IsPreferred = 1 
            AND MA.IsActive = 1 
            AND MSI.IsActive = 1
            ORDER BY MA.AddressTypeID
        ) MASTERADDRESSSUB
        GROUP BY 
			
            MSI.SupplierNumber,
            MASTERADDRESSSUB.ProvinceName,
            MASTERADDRESSSUB.DistrictName,
            MASTERADDRESSSUB.MunicipalityName,
            MASTERADDRESSSUB.CityName,
            MASTERADDRESSSUB.SuburbName,
            MBET.[Name],
			MBEE.BBBEEStatusLevelOfContributorID,
            MSI.MASterSupplierIdentificationID)
    

    -- Insert the results from the CTE into the results table variable
    INSERT INTO @Results
    SELECT * FROM SupplierData;

    -- Select results from the table variable
     SELECT * FROM @Results;


END
GO
