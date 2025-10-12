USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierCommodityQuestinnareOos]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTSupplierCommodityQuestinnareOos]
 @UserID INT  
,@CreateDateFrom DATE  = NULL   
,@CreateDateTO DATE = NULL		 
,@CreatedBy VARCHAR(50) = NULL
,@AuthorisedBy VARCHAR(50) = NULL	
,@QuestionnareStatus VARCHAR(50) = NULL
,@SupplierCommodity VARCHAR(100) = ''                                        
,@OoSIds varchar(max)
AS
BEGIN

	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;

 IF OBJECT_ID('tempdb..#DepartmentCount') IS NOT NULL
 DROP TABLE #DepartmentCount;


	SELECT  j.Name,
		    j.OOSState as Department,
		    SUM(GovNumber) as GovNumber
	INTO #DepartmentCount
	FROM 
	(
			SELECT DISTINCT 
				xs.Name,
				xs.OOSState,
				scq.MDGovermentID,
			(CASE WHEN scq.MDGovermentID IS NULL THEN 0 ELSE 1 END) AS GovNumber
			FROM dbo.MDCommoditySegment AS segment
			INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
			INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
			INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
			INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
			INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
			INNER JOIN ContactDetails cx ON cx.UserID = scq.CreatedUserID
			LEFT  JOIN ContactDetails ap ON ap.UserID = scq.AuthorisedBy
			INNER JOIN MDGovernmentType mxx ON scq.MDGovermentID = mxx.GovernmentTypeID
			INNER JOIN SelectedOrganOfState xs on xs.OOSState = mxx.Name 
			AND (scq.MDGovermentID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
			OR @OoSIds = null or @OoSIds = '')
			AND (qs.Name = @QuestionnareStatus OR  @QuestionnareStatus IS NULL)																		
			AND (cx.Email = @CreatedBy OR  @CreatedBy IS NULL)
			AND (ap.Email = @AuthorisedBy OR  @AuthorisedBy IS NULL)
			AND (commodity.Name LIKE '%' + @SupplierCommodity + '%' OR  @SupplierCommodity = '' OR  @SupplierCommodity IS NULL)								
			AND ((CONVERT(date,scq.CreatedDate , 103) >= CONVERT(date,@CreateDateFrom , 103) AND CONVERT(date,scq.CreatedDate , 103) <= CONVERT(date,@CreateDateTO , 103)) OR COALESCE(@CreateDateFrom,@CreateDateTO) IS NULL)	
			group by xs.Name, xs.OOSState, scq.MDGovermentID
	) as  j 
	group by J.Name, j.OOSState	 


		SELECT DISTINCT (CASE WHEN (x.GovNumber IS NULL) THEN y.Name ELSE x.Name END) as [Name],
		   (CASE WHEN (x.GovNumber IS NULL) THEN y.OOSState ELSE x.Department END) as Department, 
		   (CASE WHEN (x.GovNumber IS NULL) THEN y.EmployeeCount ELSE x.GovNumber END) AS EmployeeCount 
		   FROM SelectedOrganOfState y INNER JOIN #DepartmentCount x 
		   ON 	y.OOSState = x.Department
		   WHERE  y.UserId = @UserID
END
GO
