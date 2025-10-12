USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTQuestionnaireDetailsLogs]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTQuestionnaireDetailsLogs]
-- Add the parameters for the stored procedure here
@SupplierCommodityQuestionnareID int 

AS
	BEGIN
		-- SET NOCOUNT ON added to prevent extra result sets from
		-- interfering with SELECT statements.
		SET NOCOUNT ON;

		-- Insert statements for procedure here
		SET NOCOUNT ON;
		SET transaction isolation level read uncommitted;

	
		SELECT  scql.QuestionnareNumber,
				Commodity.Name AS 'Supplier Commodity',
				CONCAT(cx.Email, ' / ', CONVERT(date, scql.CreatedDate, 103)) as CreatedByEmail,
				(CASE WHEN (scql.EditUserID IS NOT NULL) THEN (SELECT TOP 1 EMAIL FROM ContactDetails WHERE UserID = scql.[EditUserID]) ELSE (SELECT TOP 1 EMAIL FROM ContactDetails WHERE UserID = scql.[CreatedUserID]) END) as UserDetail,
				(CASE WHEN (scql.EditDate IS NOT NULL) THEN CONVERT(varchar,scql.EditDate, 120) ELSE CONVERT(varchar,scql.CreatedDate, 120) END) as DateReported,
				CONVERT(date, scql.QuestionnareEndDate, 103) AS QuestionnaireEndDate,
				qs.Name as Status
				FROM dbo.MDCommoditySegment AS segment
				INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
				INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
				INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
				INNER JOIN SupplierCommodityQuestionnare  scq  ON commodity.CommodityID = scq.CommodityID		
				INNER JOIN SupplierCommodityQuestionnareLog scql ON scql.SupplierCommodityQuestionnareID = scq.SupplierCommodityQuestionnareID		
				INNER JOIN MDQuestionaireStatus qs ON scql.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
				INNER JOIN ContactDetails cx ON cx.UserID = scql.CreatedUserID
		WHERE scql.SupplierCommodityQuestionnareID  = @SupplierCommodityQuestionnareID
		ORDER BY scql.SupplierCommodityQuestionnareLogID DESC
	END
GO
