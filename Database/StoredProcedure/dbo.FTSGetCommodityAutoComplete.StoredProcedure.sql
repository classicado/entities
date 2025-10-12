USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSGetCommodityAutoComplete]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:                            Japie Teunissen
-- Create date: 2016-02-03
-- Description:   Get comm auto compl
-- Usage:                              EXEC dbo.[FTSGetCommodityAutoComplete] 'cardio'
-- Usage:                              EXEC dbo.[FTSGetCommodityAutoComplete] 'off'
-- Usage:                              EXEC dbo.[FTSGetCommodityAutoComplete] 'office'
-- Usage:                              EXEC dbo.[FTSGetCommodityAutoComplete] 'printer'
-- Usage:                              EXEC dbo.[FTSGetCommodityAutoComplete] 'catering'
-- Usage:                              EXEC dbo.[FTSGetCommodityAutoComplete] 'hotel'
-- =============================================
CREATE PROCEDURE [dbo].[FTSGetCommodityAutoComplete]
    (
     @InputCommoditySearchPhrase VARCHAR(300)
    )
AS
    BEGIN
        SET NOCOUNT ON;
        SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
---------------------------------------------------------------declare
        DECLARE
            @LocalCommoditySearchPhrase AS VARCHAR(600)
           ,@LocalTopResults AS INT

        SELECT
                @LocalTopResults = sc.[Value]
            FROM
                [dbo].[SystemConfiguration] sc
            WHERE
                [Key] = 'SEARCH_AUTO_COMPLETE_LIST_LENGTH'

        SELECT
                @LocalCommoditySearchPhrase = '"' + @InputCommoditySearchPhrase + '*"'
        SELECT
                @LocalCommoditySearchPhrase = REPLACE(@LocalCommoditySearchPhrase, ' ', '*" and "')

--gets the DISTINCT mdfamily, code, order desc by rank
                SELECT 
                        FT_TBL.CommodityName
                       ,'Commodity' CommodityType
					    ,FT_TBL.CommodityID
                    FROM
                        dbo.[vFTSMDCommodityXML] AS FT_TBL
                        INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [CommodityName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
						INNER JOIN MDCommodity c on c.CommodityID=FT_TBL.CommodityID
					WHERE c.IsActive=1

				UNION

--gets the DISTINCT mdfamily, code, order desc by rank
                SELECT 
                        FT_TBL.ClassName
                       ,'Class' CommodityType
					   ,FT_TBL.CommodityClassID
                    FROM
                        [vFTSMDCommodityXML] AS FT_TBL
                        INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [ClassName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
                        INNER JOIN MDCommodityClass cl on cl.CommodityClassID=FT_TBL.CommodityClassID
					WHERE cl.IsActive=1 
					                                                       
				UNION

--gets the DISTINCT mdfamily, code, order desc by rank
                SELECT 
                        FT_TBL.FamilyName
                       ,'Family' CommodityType
					   ,ft_tbl.CommodityFamilyID
                    FROM
                        [vFTSMDCommodityXML] AS FT_TBL
                        INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [FamilyName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
						INNER JOIN MDCommodityFamily f on f.CommodityFamilyID=FT_TBL.CommodityFamilyID
					WHERE f.IsActive=1 

				UNION

--gets the DISTINCT mdfamily, code, order desc by rank
                SELECT 
                        FT_TBL.SegmentName
                       ,'Segment' CommodityType
					   ,ft_tbl.CommoditySegmentID
                       --,KEY_TBL.RANK
                    FROM
                        [vFTSMDCommodityXML] AS FT_TBL
                        INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [SegmentName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
						INNER JOIN MDCommoditySegment s on s.CommoditySegmentID=FT_TBL.CommoditySegmentID
					WHERE s.IsActive=1

                ORDER BY CommodityName ASC

    END
GO
