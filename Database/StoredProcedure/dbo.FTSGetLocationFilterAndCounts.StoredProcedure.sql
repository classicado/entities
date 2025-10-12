USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSGetLocationFilterAndCounts]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Japie Teunissen
-- Create date: 2016-01-16
-- Description:	Get province count fo whatever location (prov, city, suburb etc)
-- Princieple: Get the location hits per each area (address, loc, pw, nw), then count distinct masters
-- Usage:		EXEC dbo.[FTSGetLocationFilterAndCounts] 'vik', 'cardiov', 'gauteng'
-- Usage:		EXEC dbo.[FTSGetLocationFilterAndCounts] 'acc', 'manage', 'mpu'
-- Usage:		EXEC dbo.[FTSGetLocationFilterAndCounts] '', 'office', ''                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
-- Usage:		EXEC dbo.[FTSGetLocationFilterAndCounts] 'acc', 'management','moreleta' -- this returns the count of suppl in the search that is in same municipality as loc phrase
-- Usage:		EXEC dbo.[FTSGetLocationFilterAndCounts] 'acc', 'management','gauteng' -- this returns the count of suppl in the search that is in same municipality as loc phrase
-- Usage:		EXEC dbo.[FTSGetLocationFilterAndCounts] '', 'management','mor' -- this returns the count of suppl in the search that is in same municipality as loc phrase
-- Usage:		EXEC dbo.[FTSGetLocationFilterAndCounts] '', '', 'mor'
-- =============================================
CREATE PROCEDURE [dbo].[FTSGetLocationFilterAndCounts]
    (
     @InputLocalitySearchPhrase VARCHAR(300)
    )
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
		-----------------------------------------------------------------Declarations
        DECLARE
           @LocalLocalitySearchPhrase AS VARCHAR(600)

        SELECT
                @LocalLocalitySearchPhrase = '"' + LTRIM(RTRIM(@InputLocalitySearchPhrase)) + '*"'
        SELECT
                @LocalLocalitySearchPhrase = REPLACE(@LocalLocalitySearchPhrase, ' ', '*" and "')

	-------------------------------------------------------------------------------------get the suburbs that hit on pw
						SELECT DISTINCT
								FT_TBL.SuburbName + ', ' + FT_TBL.[CityName] + ', ' + FT_TBL.[MunicipalityName] [Location]
								,'Suburb' [Type]
								,cast('1' as int) [Suppliers]
								,FT_TBL.SuburbID LocalityID
							FROM
								vFTSMDLocalityXML AS FT_TBL
								INNER JOIN CONTAINSTABLE(vFTSMDLocalityXML, [SuburbName], @LocalLocalitySearchPhrase) AS KEY_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
								
		---------------------------------------------------------------------------------------get the cities that hit on pw
						UNION
						SELECT DISTINCT
								FT_TBL.CityName + ', ' + FT_TBL.[MunicipalityName] [Location]
								,'City' [Type]
								,cast('1' as int) [Suppliers]
							   ,FT_TBL.CityID LocalityID
							FROM
								vFTSMDLocalityXML AS FT_TBL
								INNER JOIN CONTAINSTABLE(vFTSMDLocalityXML, [CityName], @LocalLocalitySearchPhrase) AS KEY_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
								
		-----------------------------------------------------------------------------------------get the munic that hit on pw
						UNION
						SELECT DISTINCT
								FT_TBL.[MunicipalityName] + ', ' + FT_TBL.[DistrictName] [Location]
								,'Municipality' [Type]
								,cast('1' as int) [Suppliers]
							   ,FT_TBL.[MunicipalityID] LocalityID
							FROM
								vFTSMDLocalityXML AS FT_TBL
								INNER JOIN CONTAINSTABLE(vFTSMDLocalityXML, [MunicipalityName], @LocalLocalitySearchPhrase) AS KEY_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
														
		-----------------------------------------------------------------------------------------get the district that hit on pw
						UNION
						SELECT DISTINCT
								FT_TBL.[DistrictName] + ', ' + FT_TBL.[ProvinceName] [Location]
								,'District' [Type]
								,cast('1' as int) [Suppliers]
							   ,FT_TBL.[DistrictID] LocalityID
							FROM
								vFTSMDLocalityXML AS FT_TBL
								INNER JOIN CONTAINSTABLE(vFTSMDLocalityXML, [DistrictName], @LocalLocalitySearchPhrase) AS KEY_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
								
		-----------------------------------------------------------------------------------------get the district that hit on pw
						UNION
						SELECT DISTINCT
								FT_TBL.[ProvinceName] [Location]
								,'Province' [Type]
								,cast('1' as int) [Suppliers]
							   ,FT_TBL.[ProvinceID] LocalityID
							FROM
								vFTSMDLocalityXML AS FT_TBL
								INNER JOIN CONTAINSTABLE(vFTSMDLocalityXML, [ProvinceName], @LocalLocalitySearchPhrase) AS KEY_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
								
						ORDER BY [Location]
    END

	--EXEC dbo.[FTSGetProvinceCounts] 'accenture', 'information technology','centurion'
	--EXEC dbo.[FTSGetSearchResultsInclName] 'accenture', 'information technology','centurion'
	--EXEC dbo.[FTSGetSearchResultsInclName] 'accenture', 'information technology','gauteng'
	--EXEC dbo.[FTSGetSearchResultsInclName] 'accenture', 'information technology','kwazulu-natal'
GO
