USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSGetLocationAutoComplete]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Japie Teunissen
-- Create date: 2016-01-27
-- Description:	Get location auto compl
-- Usage:		EXEC dbo.[FTSGetLocationAutoComplete] 'more', 'City' -- test suburb
-- Usage:		EXEC dbo.[FTSGetLocationAutoComplete] 'pret', 'City' -- test city
-- Usage:		EXEC dbo.[FTSGetLocationAutoComplete] 'tshw', 'City' -- test municipality
-- Usage:		EXEC dbo.[FTSGetLocationAutoComplete] 'tshw', 'City' -- test district
-- Usage:		EXEC dbo.[FTSGetLocationAutoComplete] 'Gauteng', 'Province' -- test province
-- Usage:		EXEC dbo.[FTSGetLocationAutoComplete] 'st', '' -- test all
-- Usage:		EXEC dbo.[FTSGetLocationAutoComplete] 'morningside', '' -- test same loc name different parents
-- =============================================
CREATE PROCEDURE [dbo].[FTSGetLocationAutoComplete]
    (
	 @InputLocationSearchPhrase VARCHAR(300),	 
	 @InputLocationSearchType VARCHAR(50) = ''
    )
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
		---------------------------------------------------------------declare
		DECLARE
			@LocalLocationSearchPhrase AS VARCHAR(600)
			,@LocalTopResults AS INT 
	
		SELECT @LocalTopResults = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='SEARCH_AUTO_COMPLETE_LIST_LENGTH'

		SELECT
				@LocalLocationSearchPhrase = '"' + @InputLocationSearchPhrase + '*"'
		SELECT
				@LocalLocationSearchPhrase = REPLACE(@LocalLocationSearchPhrase, ' ', '*" and "')


		--gets the DISTINCT suburb, code, rank
		IF @InputLocationSearchType = 'Suburb'
		SELECT DISTINCT 
		   FT_TBL.suburbname + ', ' + FT_TBL.[DistrictName] LocationConcat, 
		   'Suburb' LocationType,
		   [FT_TBL].[SuburbID] LocationID
		FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
		   CONTAINSTABLE (vFTSMDLocalityXML,[suburbname],@LocalLocationSearchPhrase) AS KEY_TBL
		   ON FT_TBL.WardID = KEY_TBL.[KEY]

		--gets the DISTINCT city, code, rank
		IF @InputLocationSearchType = 'City'
		SELECT DISTINCT 
		   FT_TBL.cityname + ', ' + FT_TBL.[MunicipalityName] LocationConcat,
		   'City' LocationType,
		   [FT_TBL].[CityID] LocationID
		FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
		   CONTAINSTABLE (vFTSMDLocalityXML,[cityname],@LocalLocationSearchPhrase) AS KEY_TBL
		   ON FT_TBL.WardID = KEY_TBL.[KEY]

		   --gets the DISTINCT municipality, code, rank
		IF @InputLocationSearchType = 'Municipality'
		SELECT DISTINCT 
		   FT_TBL.municipalityname + ', ' + FT_TBL.[DistrictName] LocationConcat,
		   'Municipality' LocationType,
		   [FT_TBL].[MunicipalityID] LocationID
		FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
		   CONTAINSTABLE (vFTSMDLocalityXML,[municipalityname],@LocalLocationSearchPhrase) AS KEY_TBL
		   ON FT_TBL.WardID = KEY_TBL.[KEY]

		   --gets the DISTINCT district, code, rank
		IF @InputLocationSearchType = 'District'
		SELECT DISTINCT
		   FT_TBL.districtname + ', ' + FT_TBL.[ProvinceName] LocationConcat,
		   'District' LocationType,
		   [FT_TBL].[DistrictID] LocationID
		FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
		   CONTAINSTABLE (vFTSMDLocalityXML,[districtname],@LocalLocationSearchPhrase) AS KEY_TBL
		   ON FT_TBL.WardID = KEY_TBL.[KEY]

		   --gets the DISTINCT province, code, rank
		IF @InputLocationSearchType = 'Province'
		--INSERT INTO #MDLocationTotalHits
		SELECT DISTINCT 
		   FT_TBL.provincename + ', ' + FT_TBL.[CountryName] LocationConcat,
		   'Province' LocationType,
		   [FT_TBL].[ProvinceID] LocationID
		FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
		   CONTAINSTABLE (vFTSMDLocalityXML,[provincename],@LocalLocationSearchPhrase) AS KEY_TBL
		   ON FT_TBL.WardID = KEY_TBL.[KEY]



--gets the DISTINCT suburb, code, rank
		IF @InputLocationSearchType = '' 
		BEGIN
			
			SELECT DISTINCT 
			   FT_TBL.suburbname + ', ' + FT_TBL.[DistrictName] LocationConcat,
			   'Suburb' LocationType,
			   [FT_TBL].[SuburbID] LocationID
			FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
			   CONTAINSTABLE (vFTSMDLocalityXML,[suburbname],@LocalLocationSearchPhrase) AS KEY_TBL
			   ON FT_TBL.WardID = KEY_TBL.[KEY]

			UNION

			--gets the DISTINCT city, code, rank
			SELECT DISTINCT 
			   FT_TBL.cityname + ', ' + FT_TBL.[MunicipalityName] LocationConcat,
			   'City' LocationType,
			   [FT_TBL].[CityID] LocationID
			FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
			   CONTAINSTABLE (vFTSMDLocalityXML,[cityname],@LocalLocationSearchPhrase) AS KEY_TBL
			   ON FT_TBL.WardID = KEY_TBL.[KEY]

			UNION

			   --gets the DISTINCT municipality, code, rank
			SELECT DISTINCT 
			   FT_TBL.municipalityname + ', ' + FT_TBL.[DistrictName] LocationConcat,
			   'Municipality' LocationType,
			   [FT_TBL].[MunicipalityID] LocationID
			FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
			   CONTAINSTABLE (vFTSMDLocalityXML,[municipalityname],@LocalLocationSearchPhrase) AS KEY_TBL
			   ON FT_TBL.WardID = KEY_TBL.[KEY]

			UNION
			   --gets the DISTINCT district, code, rank
			SELECT DISTINCT 
			   FT_TBL.districtname + ', ' + FT_TBL.[ProvinceName] LocationConcat,
			   'District' LocationType,
			   [FT_TBL].[DistrictID] LocationID
			FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
			   CONTAINSTABLE (vFTSMDLocalityXML,[districtname],@LocalLocationSearchPhrase) AS KEY_TBL
			   ON FT_TBL.WardID = KEY_TBL.[KEY]

			UNION

			   --gets the DISTINCT province, code, rank
			SELECT DISTINCT 
			   FT_TBL.provincename + ', ' + FT_TBL.[CountryName] LocationConcat,
			   'Province' LocationType,
			   [FT_TBL].[ProvinceID] LocationID
			FROM vFTSMDLocalityXML AS FT_TBL INNER JOIN
			   CONTAINSTABLE (vFTSMDLocalityXML,[provincename],@LocalLocationSearchPhrase) AS KEY_TBL
			   ON FT_TBL.WardID = KEY_TBL.[KEY]

		END

END
GO
