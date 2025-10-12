USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSGetNameAutoComplete]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Japie Teunissen
-- Create date: 2016-01-27
-- Description:	Get name auto compl
-- Usage:		EXEC dbo.[FTSGetNameAutoComplete] 'accen' -- test legalname
-- Usage:		EXEC dbo.[FTSGetNameAutoComplete] 'casme' -- test tradingname
-- Usage:		EXEC dbo.[FTSGetNameAutoComplete] 'woo' -- test tradingname
-- =============================================
CREATE PROCEDURE [dbo].[FTSGetNameAutoComplete]
    (
	 @InputNameSearchPhrase VARCHAR(200)
    )
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

		---------------------------------------------------------------declare
		DECLARE
			@LocalNameSearchPhrase AS VARCHAR(200)
			,@LocalTopResults AS INT

		SELECT @LocalTopResults = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='SEARCH_AUTO_COMPLETE_LIST_LENGTH'


		SELECT
				@LocalNameSearchPhrase = '"' + @InputNameSearchPhrase + '*"'
		SELECT
				@LocalNameSearchPhrase = REPLACE(@LocalNameSearchPhrase, ' ', '*" and "')

		---------------------------------------------------------------puts together the searchword
		IF OBJECT_ID('tempdb..#MDNameTotalHits') IS NOT NULL 
			DROP TABLE #MDNameTotalHits;
		---------------------------------------------------------------gets all the legal and trading names
		-- Table to hold comb of MD tables with names
		CREATE TABLE #MDNameTotalHits
		(
			SupplierName varchar(200) not NULL
			,SupplierType varchar(100) NOT NULL
			,MasterSupplierIdentificationID int NOT NULL
			,SupplierNameRank INT not NULL
		)

		--gets the DISTINCT legalname
		INSERT INTO #MDNameTotalHits
		SELECT DISTINCT
				FT_TBL.LegalName
				,FT_TBL.Name [Type]
				,[FT_TBL].[MasterSupplierIdentificationID]
				,KEY_TBL.RANK NameRelevance
			FROM
				[vFTSCommodity] AS FT_TBL
				INNER JOIN CONTAINSTABLE([vFTSCommodity], (LegalName), @LocalNameSearchPhrase) AS KEY_TBL ON FT_TBL.MasterCommodityGroupItemID = KEY_TBL.[KEY]

		--gets the DISTINCT tradingname
		INSERT INTO #MDNameTotalHits
		SELECT DISTINCT
				FT_TBL.TradingName
				,FT_TBL.Name [Type]
				,[FT_TBL].[MasterSupplierIdentificationID]
				,KEY_TBL.RANK NameRelevance
			FROM
				[vFTSCommodity] AS FT_TBL
				INNER JOIN CONTAINSTABLE([vFTSCommodity], (TradingName), @LocalNameSearchPhrase) AS KEY_TBL ON FT_TBL.MasterCommodityGroupItemID = KEY_TBL.[KEY]

		--SELECT TOP (@LocalTopResults) Name FROM #MDNameTotalHits
		SELECT SupplierName, SupplierType,[MasterSupplierIdentificationID] FROM #MDNameTotalHits
		ORDER BY SupplierNameRank DESC
END
GO
