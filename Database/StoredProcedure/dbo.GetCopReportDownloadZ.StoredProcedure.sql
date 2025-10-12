USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCopReportDownloadZ]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetCopReportDownloadZ]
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
        OwnedByForeign DECIMAL(18,2),
		SupplierClassification NVARCHAR(255),
		SupplierSubClassification NVARCHAR(255),
		GovernmentType NVARCHAR(255),
		IDType NVARCHAR(255),
		BusinessStatusID NVARCHAR(255),
		LegalName NVARCHAR(255)
    );

CREATE TABLE #tempTableMaaa (SupplierNumber VARCHAR(100));

INSERT INTO #tempTableMaaa (SupplierNumber)
VALUES
    ('MAAA0000407'),
    ('MAAA0000517'),
    ('MAAA0000540'),
    ('MAAA0000765'),
    ('MAAA0001011'),
    ('MAAA0001049'),
    ('MAAA0001214'),
    ('MAAA0001460'),
    ('MAAA0001820'),
    ('MAAA0002912'),
    ('MAAA0002929'),
    ('MAAA0003026'),
    ('MAAA0003145'),
    ('MAAA0003591'),
    ('MAAA0004601'),
    ('MAAA0005228'),
    ('MAAA0005388'),
    ('MAAA0005432'),
    ('MAAA0005625'),
    ('MAAA0006110'),
    ('MAAA0007292'),
    ('MAAA0007561'),
    ('MAAA0007692'),
    ('MAAA0007751'),
    ('MAAA0008860'),
    ('MAAA0009255'),
    ('MAAA0010254'),
    ('MAAA0010627'),
    ('MAAA0010817'),
    ('MAAA0010832'),
    ('MAAA0011925'),
    ('MAAA0012096'),
    ('MAAA0012632'),
    ('MAAA0013500'),
    ('MAAA0014720'),
    ('MAAA0015753'),
    ('MAAA0016750'),
    ('MAAA0017177'),
    ('MAAA0018807'),
    ('MAAA0019793'),
    ('MAAA0019891'),
    ('MAAA0019922'),
    ('MAAA0020133'),
    ('MAAA0020743'),
    ('MAAA0021552'),
    ('MAAA0021652'),
    ('MAAA0023115'),
    ('MAAA0024357'),
    ('MAAA0025528'),
    ('MAAA0025888'),
    ('MAAA0025979'),
    ('MAAA0026062'),
    ('MAAA0026226'),
    ('MAAA0026716'),
    ('MAAA0027511'),
    ('MAAA0029609'),
    ('MAAA0030861'),
    ('MAAA0031468'),
    ('MAAA0032239'),
    ('MAAA0032615'),
    ('MAAA0033640'),
    ('MAAA0033685'),
    ('MAAA0034280'),
    ('MAAA0034330'),
    ('MAAA0034892'),
    ('MAAA0035690'),
    ('MAAA0036932'),
    ('MAAA0037017'),
    ('MAAA0037127'),
    ('MAAA0037577'),
    ('MAAA0037870'),
    ('MAAA0038116'),
    ('MAAA0042781'),
    ('MAAA0043402'),
    ('MAAA0049965'),
    ('MAAA0051684'),
    ('MAAA0054793'),
    ('MAAA0055057'),
    ('MAAA0057790'),
    ('MAAA0060000'),
    ('MAAA0064755'),
    ('MAAA0074808'),
    ('MAAA0075238'),
    ('MAAA0075510'),
    ('MAAA0076566'),
    ('MAAA0079359'),
    ('MAAA0079717'),
    ('MAAA0080068'),
    ('MAAA0080367'),
    ('MAAA0088788'),
    ('MAAA0092448'),
    ('MAAA0095016'),
    ('MAAA0095327'),
    ('MAAA0096620'),
    ('MAAA0099304'),
    ('MAAA0103175'),
    ('MAAA0114129'),
    ('MAAA0124408'),
    ('MAAA0125688'),
    ('MAAA0127014'),
    ('MAAA0128695'),
    ('MAAA0137608'),
    ('MAAA0137951'),
    ('MAAA0146218'),
    ('MAAA0148269'),
    ('MAAA0148388'),
    ('MAAA0149555'),
    ('MAAA0150382'),
    ('MAAA0154508'),
    ('MAAA0156892'),
    ('MAAA0158253'),
    ('MAAA0164320'),
    ('MAAA0164587'),
    ('MAAA0165942'),
    ('MAAA0168104'),
    ('MAAA0172352'),
    ('MAAA0189607'),
    ('MAAA0193397'),
    ('MAAA0194826'),
    ('MAAA0199754'),
    ('MAAA0217950'),
    ('MAAA0238407'),
    ('MAAA0238860'),
    ('MAAA0240254'),
    ('MAAA0241619'),
    ('MAAA0258339'),
    ('MAAA0279052'),
    ('MAAA0300335'),
    ('MAAA0320828'),
    ('MAAA0326032'),
    ('MAAA0331081'),
    ('MAAA0337589'),
    ('MAAA0337720'),
    ('MAAA0339385'),
    ('MAAA0341028'),
    ('MAAA0345280'),
    ('MAAA0348094'),
    ('MAAA0348449'),
    ('MAAA0348556'),
    ('MAAA0366936'),
    ('MAAA0367552'),
    ('MAAA0371645'),
    ('MAAA0372770'),
    ('MAAA0378141'),
    ('MAAA0390061'),
    ('MAAA0392274'),
    ('MAAA0392839'),
    ('MAAA0399915'),
    ('MAAA0400553'),
    ('MAAA0405542'),
    ('MAAA0421856'),
    ('MAAA0424439'),
    ('MAAA0437988'),
    ('MAAA0444170'),
    ('MAAA0459473'),
    ('MAAA0461423'),
    ('MAAA0465740'),
    ('MAAA0466508'),
    ('MAAA0468196'),
    ('MAAA0482977'),
    ('MAAA0500413'),
    ('MAAA0507761'),
    ('MAAA0515371'),
    ('MAAA0518169'),
    ('MAAA0526782'),
    ('MAAA0530401'),
    ('MAAA0531677'),
    ('MAAA0534155'),
    ('MAAA0535009'),
    ('MAAA0544454'),
    ('MAAA0544919'),
    ('MAAA0547862'),
    ('MAAA0550495'),
    ('MAAA0552291'),
    ('MAAA0554228'),
    ('MAAA0587013'),
    ('MAAA0588706'),
    ('MAAA0595825'),
    ('MAAA0610853'),
    ('MAAA0621578'),
    ('MAAA0625042'),
    ('MAAA0634533'),
    ('MAAA0640384'),
    ('MAAA0642810'),
    ('MAAA0660345'),
    ('MAAA0660962'),
    ('MAAA0671203'),
    ('MAAA0682001'),
    ('MAAA0692246'),
    ('MAAA0732397'),
    ('MAAA0767794'),
    ('MAAA0880749'),
    ('MAAA0886053'),
    ('MAAA0887549'),
    ('MAAA0889752'),
    ('MAAA0905024'),
    ('MAAA0911370'),
    ('MAAA0911595'),
    ('MAAA0934799'),
    ('MAAA0943527'),
    ('MAAA0945974'),
    ('MAAA0960240'),
    ('MAAA0970701'),
    ('MAAA0985735'),
    ('MAAA1051511'),
    ('MAAA1075673'),
    ('MAAA1108642'),
    ('MAAA1110727'),
    ('MAAA1120435'),
    ('MAAA1120504'),
    ('MAAA1133573'),
    ('MAAA1144385'),
    ('MAAA1154619'),
    ('MAAA1162668'),
    ('MAAA1175546'),
    ('MAAA1195460'),
    ('MAAA1203233'),
    ('MAAA1224536'),
    ('MAAA1232895'),
    ('MAAA1242863'),
    ('MAAA1274687'),
    ('MAAA1312030'),
    ('MAAA1325455'),
    ('MAAA1357537'),
    ('MAAA1359786');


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
			  AND MSI.SupplierNumber = CT.SupplierNumber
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
              AND MSI.SupplierNumber = CT.SupplierNumber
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
             AND MSI.SupplierNumber = CT.SupplierNumber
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
             AND MSI.SupplierNumber = CT.SupplierNumber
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
             AND MSI.SupplierNumber = CT.SupplierNumber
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
             LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             INNER JOIN MDSuburb mds WITH (NOLOCK) ON mds.SuburbID = mo1.SuburbID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
             AND MSI.SupplierNumber = CT.SupplierNumber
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
             LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
             AND MSI.SupplierNumber = CT.SupplierNumber
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.DirectorStatusID = (SELECT TOP 1 DirectorStatusID FROM MDDirectorStatus WHERE Code = 'A')
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('001'))
            ) AS OwnedByPeople,

            (SELECT COALESCE(SUM(mo1.OwnershipPercentage), 0.00)
             FROM MASterOwnership mo1 WITH (NOLOCK)
             INNER JOIN LINkMASterSupplierOwnership lo1 WITH (NOLOCK) ON lo1.MASterOwnershipID = mo1.MASterOwnershipID
             LEFT JOIN MDEthnicGroup mde WITH (NOLOCK)  ON mde.EthnicGroupID = mo1.EthnicGroupID
             LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             INNER JOIN MASterOwnership MO WITH (NOLOCK) ON MO.MASterOwnershipID = lo1.MASterOwnershipID
             INNER JOIN MDGender MDG WITH (NOLOCK) ON  MDG.GenderID = MO.GenderID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
             AND MSI.SupplierNumber = CT.SupplierNumber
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
             AND MSI.SupplierNumber = CT.SupplierNumber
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
             AND MSI.SupplierNumber = CT.SupplierNumber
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
             AND MSI.SupplierNumber = CT.SupplierNumber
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
             LEFT JOIN MASterSupplierIdentification MSI WITH (NOLOCK) ON MSI.MASterSupplierIdentificationID = lo1.MASterSupplierID
             INNER JOIN MDSuburb mds WITH (NOLOCK) ON mds.SuburbID = mo1.SuburbID
             WHERE lo1.MASterSupplierID = MSI.MASterSupplierIdentificationID 
             AND MSI.SupplierNumber = CT.SupplierNumber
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
             AND MSI.SupplierNumber = CT.SupplierNumber
             AND mo1.IsOwner = 1
             AND mo1.IsActive = 1
             AND mo1.IDTypeID IN (SELECT IDTypeID FROM MDIDType WHERE Code IN ('005','002','003','008','009'))
            ) AS OwnedByForeign,
			z.Name AS 'SupplierClassification',
			a.Name	AS 'SupplierSubClassification', 
			y.Name	AS 'GovernmentType',
			x.Name AS 'IDType',
			 MSD.BusinessStatusID,
			 MSD.LegalName

 FROM MASterSupplierIdentification MSI WITH (NOLOCK)
        INNER JOIN #tempTableMaaa CT ON CT.SupplierNumber = MSI.SupplierNumber
        INNER JOIN MASterSupplierDetail MSD WITH (NOLOCK) ON MSD.MASterSupplierIdentificationID = MSI.MASterSupplierIdentificationID AND MSI.IsActive = 1
        INNER JOIN MDBBBEETotalAnnualTurnover MBET WITH (NOLOCK) ON MSD.TotalAnnualTurnoverID = MBET.TotalAnnualTurnoverID
		INNER JOIN  MDGovernmentType y  ON y.GovernmentTypeID =MSD.GovernmentTypeID
		INNER JOIN  MDSupplierClassification z ON z.SupplierClassificationID =MSD.SupplierClassificationID
		INNER JOIN  MDSupplierSubClassification a ON a.SupplierSubClassificationID =MSD.SupplierSubClassificationID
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
			CT.SupplierNumber,
            MSI.SupplierNumber,
            MASTERADDRESSSUB.ProvinceName,
            MASTERADDRESSSUB.DistrictName,
            MASTERADDRESSSUB.MunicipalityName,
            MASTERADDRESSSUB.CityName,
            MASTERADDRESSSUB.SuburbName,
            MBET.[Name],
			MBEE.BBBEEStatusLevelOfContributorID,
            MSI.MASterSupplierIdentificationID,
			x.Name)
    

    -- Insert the results from the CTE into the results table variable
    INSERT INTO @Results
    SELECT * FROM SupplierData;

    -- Select results from the table variable
     SELECT * FROM @Results;

    -- Cleanup the temporary table
    DROP TABLE #tempTableMaaa;
END
GO
