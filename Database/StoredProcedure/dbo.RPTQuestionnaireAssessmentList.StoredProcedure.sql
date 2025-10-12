USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTQuestionnaireAssessmentList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga (Sprint 50)
-- Create date: 01 March 2023
-- Description:	5641 - Questionnaire List Report
-- =============================================
CREATE PROCEDURE [dbo].[RPTQuestionnaireAssessmentList]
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

	SELECT
		   x.SupplierCommodityQuestionnareID,
		   x .Description as Question,
		   mq.Name Rating,
		   (CASE WHEN x.ProvideEvidence = 1 THEN 'Yes' ELSE 'No' END) AS ProvideEvidence
    FROM [dbo].[CommodityQuestionnareAssessmentDetail] x 
	INNER JOIN MDQuestionnareAssesmentMethod  mq on x.MDMDQuestionnareAssesmentMethodID = mq.MDQuestionnareAssesmentMethodID 	
	WHERE SupplierCommodityQuestionnareID = @SupplierCommodityQuestionnareID
END
GO
