USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSGetCommodityFilterAndCount]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Japie Teunissen
-- Create date: 2016-02-24
-- Description:	Get commodity, class, fam, segm for filter including counts based on search=
-- Usage:		EXEC dbo.[FTSGetCommodityFilterAndCount] 'vik', 'cardiov', 'gauteng'
-- Usage:		EXEC dbo.[FTSGetCommodityFilterAndCount] '', 'off', 'gauteng'
-- Usage:		EXEC dbo.[FTSGetCommodityFilterAndCount] '', 'office', 'centurion'
-- Usage:		EXEC dbo.[FTSGetCommodityFilterAndCount] '', 'catering', 'mpumalanga'
-- Usage:		EXEC dbo.[FTSGetCommodityFilterAndCount] '', 'supplies equipment', ''
-- Usage:		EXEC dbo.[FTSGetCommodityFilterAndCount] '', '', 'centurion'
-- Usage:		EXEC dbo.[FTSGetCommodityFilterAndCount] '', 'cater', ''
-- Usage:		EXEC dbo.[FTSGetCommodityFilterAndCount] '', 'travel', ''
-- =============================================
CREATE PROCEDURE [dbo].[FTSGetCommodityFilterAndCount]
    (
     @InputCommoditySearchPhrase VARCHAR(300)
    )
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
		-----------------------------------------------------------------Declarations
        DECLARE
           @LocalCommoditySearchPhrase AS VARCHAR(600)


        SELECT
                @LocalCommoditySearchPhrase = '"' + LTRIM(RTRIM(@InputCommoditySearchPhrase)) + '*"'
        SELECT
                @LocalCommoditySearchPhrase = REPLACE(@LocalCommoditySearchPhrase, ' ', '*" and "')


-----------------------------------------------------------------------------------
-- Perform search as per above
-- Find all the comm, class, fam, segm that match the comm phrase but only for the suppliers that was found

IF ( @InputCommoditySearchPhrase IS NOT NULL AND @InputCommoditySearchPhrase != '')
				BEGIN
					SELECT DISTINCT
							FT_TBL.[CommodityName] Commodity
							,'Commodity' [Type]
							,FT_TBL.[CommodityID] CommID
							,isnull((select count(*)  from (	select FT_TBL.CommodityID,FT_TBL.CommodityName,l.MasterSupplierIdentificationID from  [vFTSMDCommodityXML] AS FT_TBL --on c.CommID=FT_TBL.CommodityID
									INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [CommodityName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
									inner join MasterCommodityGroupItem mcgi on mcgi.CommodityID=FT_TBL.CommodityID
									inner join MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupItemID
									inner join MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
									inner join LinkMasterSupplierCommodity l on l.MasterCommodityID=mc.MasterCommodityID
									group by FT_TBL.CommodityID,FT_TBL.CommodityName,l.MasterSupplierIdentificationID) as a
									where FT_TBL.[CommodityID]=a.CommodityID
									group by CommodityID),0) [CommCount]

						FROM
							[vFTSMDCommodityXML] AS FT_TBL
							INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [CommodityName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
						GROUP BY
							FT_TBL.[CommodityName]
							,FT_TBL.[CommodityID]  

					UNION

					SELECT DISTINCT 
							FT_TBL.[ClassName] Commodity
							,'Class' [Type]
							,FT_TBL.[CommodityClassID] CommID
							,isnull((select count(*) from (	select CommodityClassID,ClassName,MasterSupplierIdentificationID from  [vFTSMDCommodityXML] AS FT_TBL --on c.CommID=FT_TBL.CommodityID
							INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [CommodityName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
							inner join MasterCommodityGroupItem mcgi on mcgi.CommodityID=FT_TBL.CommodityID
							inner join MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupItemID
							inner join MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
							inner join LinkMasterSupplierCommodity l on l.MasterCommodityID=mc.MasterCommodityID
							group by FT_TBL.CommodityClassID,FT_TBL.ClassName,l.MasterSupplierIdentificationID) as a
							where FT_TBL.[CommodityClassID]=a.CommodityClassID
							group by CommodityClassID),0) [CommCount]
						FROM
									[vFTSMDCommodityXML] AS FT_TBL
									INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [ClassName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
						GROUP BY
							FT_TBL.[ClassName]
							,FT_TBL.[CommodityClassID] 
					
					UNION
					
						SELECT DISTINCT
							FT_TBL.[FamilyName] Commodity
							,'Family' [Type]
						   ,FT_TBL.[CommodityFamilyID] CommID
						   ,isnull((select count(*) from (	select CommodityFamilyID,FamilyName,MasterSupplierIdentificationID from  [vFTSMDCommodityXML] AS FT_TBL --on c.CommID=FT_TBL.CommodityID
							INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [CommodityName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
							inner join MasterCommodityGroupItem mcgi on mcgi.CommodityID=FT_TBL.CommodityID
							inner join MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupItemID
							inner join MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
							inner join LinkMasterSupplierCommodity l on l.MasterCommodityID=mc.MasterCommodityID
							group by FT_TBL.CommodityFamilyID,FT_TBL.FamilyName,l.MasterSupplierIdentificationID) as a
							where FT_TBL.CommodityFamilyID=a.CommodityFamilyID
							group by CommodityFamilyID),0) [CommCount]
						FROM
									[vFTSMDCommodityXML] AS FT_TBL
									INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [FamilyName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
						GROUP BY
							FT_TBL.[FamilyName]
						   ,FT_TBL.[CommodityFamilyID] 


					UNION
					   

					SELECT DISTINCT
                        FT_TBL.[SegmentName] Commodity
						,'Segment' [Type]
                       ,FT_TBL.[CommoditySegmentID] CommID
					   ,isnull((select count(*) from  (	select CommoditySegmentID,SegmentName,MasterSupplierIdentificationID from  [vFTSMDCommodityXML] AS FT_TBL --on c.CommID=FT_TBL.CommodityID
						INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [CommodityName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
						inner join MasterCommodityGroupItem mcgi on mcgi.CommodityID=FT_TBL.CommodityID
						inner join MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupItemID
						inner join MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
						inner join LinkMasterSupplierCommodity l on l.MasterCommodityID=mc.MasterCommodityID
						group by FT_TBL.CommoditySegmentID,FT_TBL.SegmentName,l.MasterSupplierIdentificationID) as a
						where FT_TBL.CommoditySegmentID=a.CommoditySegmentID
						group by A.CommoditySegmentID),0) [CommCount]
                    FROM
                                [vFTSMDCommodityXML] AS FT_TBL
                                INNER JOIN CONTAINSTABLE([vFTSMDCommodityXML], [SegmentName], @LocalCommoditySearchPhrase) AS KEY_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
                    GROUP BY
                        FT_TBL.[SegmentName]
                       ,FT_TBL.[CommoditySegmentID]  

					ORDER BY Commodity asc

			 END
    END
GO
