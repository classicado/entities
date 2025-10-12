USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTQuestionnaireList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTQuestionnaireList]
-- Add the parameters for the stored procedure here
 @UserID INT  
,@CreateDateFrom DATE= NULL                   
,@CreateDateTO DATE= NULL					 
,@CreatedBy VARCHAR(50) = NULL
,@AuthorisedBy VARCHAR(50) = NULL	
,@QuestionnareStatus VARCHAR(50) = NULL
,@SupplierCommodity VARCHAR(100) = ''                                        
,@OoSIds varchar(max)
AS
	BEGIN
		-- SET NOCOUNT ON added to prevent extra result sets from
		-- interfering with SELECT statements.
		SET NOCOUNT ON;

		-- Insert statements for procedure here
		SET NOCOUNT ON;
		SET transaction isolation level read uncommitted;

 
  		SELECT     [OrganOfStateID]
				  ,[UserID]
				  ,[RoleID]
				  ,[OoSEmailMismatchReasonID]
				  ,[OoSEmailMismatchReason]
		INTO #LinkOrganOfStateUser
		FROM MultiLinkOrganOfStateUser WHERE UserID = @UserID
		UNION
		SELECT DISTINCT  [OrganOfStateID]
					    ,[UserID]
					    ,[RoleID]
					    ,[OoSEmailMismatchReasonID]
					    ,[OoSEmailMismatchReason] 
	    FROM [LinkOrganOfStateUser] WHERE UserID = @UserID

		DECLARE @EndDateTime DATETIME; 
		DECLARE @UserGuidID UNIQUEIDENTIFIER;
	
		SELECT  
		        scq.SupplierCommodityQuestionnareID,
		        scq.QuestionnareNumber,
				Commodity.Name AS 'Supplier Commodity',
				CONCAT(cx.Email, ' / ', CONVERT(date, scq.CreatedDate, 103)) as CreatedByEmail,
				(CASE WHEN (scq.[AuthorisedBy] IS NOT NULL) THEN CONCAT((SELECT TOP 1 EMAIL FROM ContactDetails WHERE UserID = scq.[AuthorisedBy])  , ' / ', CONVERT(date, scq.CreatedDate, 103)) ELSE '' END) as ApprovedByEmail,
				CONVERT(date, scq.QuestionnareEndDate, 103) AS QuestionnaireEndDate,
				qs.Name as Status
				FROM dbo.MDCommoditySegment AS segment
				INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
				INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
				INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
				INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
				INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
				INNER JOIN ContactDetails cx ON cx.UserID = scq.CreatedUserID
				LEFT  JOIN ContactDetails ap ON ap.UserID = scq.AuthorisedBy
		WHERE (
				(SELECT COUNT(*)
				 FROM UserRole UR
				 Inner join LinkUserRole LR on UR.RoleID = LR.RoleID
				 WHERE LR.UserID = CONVERT(INT, @UserID)
				 AND (UR.EventCode = 'QUESTIONNAIRE_AUTHORISER' OR UR.EventCode = 'ROLE_ORGANSOS_REPORTING' OR  UR.EventCode = 'QUESTIONNAIRE_CREATOR' ) ) > 0		
			  OR
				  scq.MDGovermentID IN
				  (                                                                                           
					SELECT  l.OrganOfStateID																						
					FROM [#LinkOrganOfStateUser] l																					
					INNER JOIN MDGovernmentType t on t.GovernmentTypeID = l.OrganOfStateID											
					INNER JOIN [#LinkOrganOfStateUser] AllUsers on AllUsers.OrganOfStateID = l.OrganOfStateID						
					WHERE l.UserID = CONVERT(INT, @UserID) AND  scq.IsDeleted = 0
				  )
			   )	
		AND (scq.MDGovermentID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		OR @OoSIds = null or @OoSIds = '')
		AND (qs.Name = @QuestionnareStatus OR  @QuestionnareStatus IS NULL)																		
		AND (cx.Email = @CreatedBy OR  @CreatedBy IS NULL)
		AND (ap.Email = @AuthorisedBy OR  @AuthorisedBy IS NULL)
		AND (commodity.Name LIKE '%' + @SupplierCommodity + '%' OR  @SupplierCommodity = '' OR  @SupplierCommodity IS NULL)								
		AND ((CONVERT(date,scq.CreatedDate , 103) >= CONVERT(date,@CreateDateFrom , 103) AND CONVERT(date,scq.CreatedDate , 103) <= CONVERT(date,@CreateDateTO , 103)) OR COALESCE(@CreateDateFrom,@CreateDateTO) IS NULL)																							
		ORDER BY scq.SupplierCommodityQuestionnareID DESC
	END
GO
