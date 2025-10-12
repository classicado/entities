USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommoditySearchBreakdown]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2016/09/19
-- Description:	Selects a list of view the user has access to
-- Usage:			EXEC [dbo].[GetCommoditySearchBreakdown] 'construction', 

-- Update:		2016/10/17
-- Description:	Includes returning of children where a parent level is found
-- =============================================
CREATE PROCEDURE [dbo].[GetCommoditySearchBreakdown] 
@CommoditySearchPhrase VARCHAR(200), 
@CommoditySearchCountOUT INT = 0 OUT, 
@CommoditySearchCountMaxOUT INT = 0 OUT, 
@CommoditySearchSimilarPhraseOUT VARCHAR(200) = '' OUT
AS
     BEGIN
         SET NOCOUNT ON;
		  CREATE TABLE #commSearchResult
		  ( 
				CommodityName varchar(500) NULL, CommodityType varchar(50) NULL, CommodityID varchar(500) NOT NULL
		  );

		  CREATE TABLE #commGridResult
		  ( 
				SegmentID int NULL, SegmentCode varchar(50) NULL, SegmentName varchar(500) NULL, 
				FamilyID int NULL, FamilyCode varchar(50) NULL, FamilyName varchar(500) NULL,
				ClassID int NULL, ClassCode varchar(50) NULL, ClassName varchar(500) NULL,
				CommodityID int NULL, CommodityCode varchar(50) NULL, CommodityName varchar(500) NULL, 
				CommodityType varchar(50)
		  );

         INSERT INTO #commSearchResult
		  EXEC dbo.FTSGetCommodityAutoComplete @CommoditySearchPhrase;

         DECLARE @CommodityType VARCHAR(50);
         DECLARE @CommodityID INT;
         DECLARE comm_cursor CURSOR
         FOR SELECT CommodityType,
                    CommodityID
             FROM #commSearchResult;
         OPEN comm_cursor;
         FETCH NEXT FROM comm_cursor INTO @CommodityType, @CommodityID;
         WHILE @@FETCH_STATUS = 0
             BEGIN
                 IF @CommodityType = 'Segment'
                     BEGIN
                         INSERT INTO #commGridResult
                                SELECT segment.CommoditySegmentID AS SegmentID,
							    segment.Code AS SegmentCode,
                                       segment.Name AS SegmentName,
                                       family.CommodityFamilyID AS FamilyID,
                                       family.Code AS FamilyCode,
                                       family.Name AS FamilyName,
                                       class.CommodityClassID AS ClassID,
                                       class.Code AS ClassCode,
                                       class.Name AS ClassName,
                                       commodity.CommodityID AS CommodityID,
                                       commodity.Code AS CommodityCode,
                                       commodity.Name AS CommodityName,
							    @CommodityType AS CommodityType
                                FROM dbo.MDCommoditySegment AS segment
                                INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
                                INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
                                INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
                                WHERE 
						  segment.Name LIKE '%' + @CommoditySearchPhrase + '%'
						  AND segment.IsActive = 1
						  AND family.IsActive=1
						  AND class.IsActive=1
						  AND commodity.IsActive=1;
						  --segment.CommoditySegmentID = @CommodityID;
                     END;
                 ELSE
                 IF @CommodityType = 'Family'
                     BEGIN
                         INSERT INTO #commGridResult
                                SELECT segment.CommoditySegmentID AS SegmentID,
							    segment.Code AS SegmentCode,
                                       segment.Name AS SegmentName,
                                       family.CommodityFamilyID AS FamilyID,
                                       family.Code AS FamilyCode,
                                       family.Name AS FamilyName,
                                       class.CommodityClassID AS ClassID,
                                       class.Code AS ClassCode,
                                       class.Name AS ClassName,
                                       commodity.CommodityID AS CommodityID,
                                       commodity.Code AS CommodityCode,
                                       commodity.Name AS CommodityName,
							    @CommodityType AS CommodityType
                                FROM dbo.MDCommoditySegment AS segment
                                     INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
                                INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
                                INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
                                WHERE 
						  family.Name LIKE '%' + @CommoditySearchPhrase + '%'
						  AND segment.IsActive = 1
						  AND family.IsActive=1
						  AND class.IsActive=1
						  AND commodity.IsActive=1;
						  --family.CommodityFamilyID = @CommodityID;
                     END;
                 ELSE
                 IF @CommodityType = 'Class'
                     BEGIN
                         INSERT INTO #commGridResult
                                SELECT segment.CommoditySegmentID AS SegmentID,
							    segment.Code AS SegmentCode,
                                       segment.Name AS SegmentName,
                                       family.CommodityFamilyID AS FamilyID,
                                       family.Code AS FamilyCode,
                                       family.Name AS FamilyName,
                                       class.CommodityClassID AS ClassID,
                                       class.Code AS ClassCode,
                                       class.Name AS ClassName,
                                       commodity.CommodityID AS CommodityID,
                                       commodity.Code AS CommodityCode,
                                       commodity.Name AS CommodityName,
							    @CommodityType AS CommodityType
                                FROM dbo.MDCommoditySegment AS segment
                                     INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
                                     INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
                                INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
                                WHERE 
						  class.Name LIKE '%' + @CommoditySearchPhrase + '%'
						  AND segment.IsActive = 1
						  AND family.IsActive=1
						  AND class.IsActive=1
						  AND commodity.IsActive=1;
						  --class.CommodityClassID = @CommodityID;
                     END;
                 ELSE
                 IF @CommodityType = 'Commodity' -- Only return low level for selection
                     BEGIN
                         INSERT INTO #commGridResult
                                SELECT segment.CommoditySegmentID AS SegmentID,
							    segment.Code AS SegmentCode,
                                       segment.Name AS SegmentName,
                                       family.CommodityFamilyID AS FamilyID,
                                       family.Code AS FamilyCode,
                                       family.Name AS FamilyName,
                                       class.CommodityClassID AS ClassID,
                                       class.Code AS ClassCode,
                                       class.Name AS ClassName,
                                       commodity.CommodityID AS CommodityID,
                                       commodity.Code AS CommodityCode,
                                       commodity.Name AS CommodityName,
							    @CommodityType AS CommodityType
                                FROM dbo.MDCommoditySegment AS segment
                                     INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
                                     INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
                                     INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
                                WHERE commodity.CommodityID = @CommodityID
						  AND segment.IsActive = 1
						  AND family.IsActive=1
						  AND class.IsActive=1
						  AND commodity.IsActive=1;
                     END;;;
                 FETCH NEXT FROM comm_cursor INTO @CommodityType, @CommodityID;
             END;
         CLOSE comm_cursor;
         DEALLOCATE comm_cursor;

	    SET @CommoditySearchSimilarPhraseOUT = 
		  ISNULL((
			 SELECT SUBSTRING(
			 (SELECT TOP 3 '" vs "' + g.CommodityName FROM 
			 (SELECT DISTINCT grid.CommodityName AS [CommodityName]
				FROM #commGridResult grid 
				WHERE grid.CommodityID IS NOT NULL 
				AND grid.CommodityType = 'Commodity')
			 AS g
			 WHERE LEN (g.CommodityName) < 20
			 ORDER BY NEWID()
			 FOR XML PATH('')), 6, 100) + '"' AS comm
		   ),'');
		   	    	    
	    SET @CommoditySearchCountOUT = 
		  (SELECT COUNT([count].CommodityID) 
			 FROM 
			 (SELECT DISTINCT
				grid.SegmentID, grid.SegmentCode, grid.SegmentName, grid.FamilyID,
				grid.FamilyCode, grid.FamilyName, grid.ClassID, grid.ClassCode,
				grid.ClassName, grid.CommodityID, grid.CommodityCode, grid.CommodityName,
				'Commodity' [CommodityType]
			  FROM #commGridResult grid 
			  WHERE grid.CommodityID IS NOT NULL) AS [count]
		  );

	    SET @CommoditySearchCountMaxOUT = CAST((SELECT sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='COMMODITY_SEARCH_MAX_RESULTS' AND sc.ConfigBuild='default') AS INT)

         SELECT DISTINCT TOP (@CommoditySearchCountMaxOUT)
			 grid.SegmentID,
                grid.SegmentCode,
                grid.SegmentName,
                grid.FamilyID,
			 grid.FamilyCode,
                grid.FamilyName,
                grid.ClassID,
			 grid.ClassCode,
                grid.ClassName,
                grid.CommodityID,
			 grid.CommodityCode,
                grid.CommodityName,
			 'Commodity' [CommodityType]
         FROM #commGridResult grid 
	    WHERE grid.CommodityID IS NOT NULL
         ORDER BY grid.SegmentName, grid.FamilyName, grid.ClassName, grid.CommodityName;

         DROP TABLE #commSearchResult;
         DROP TABLE #commGridResult;
     END;

GO
