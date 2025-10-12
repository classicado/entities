USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityQuestionnareAssessmentMethodList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga (Sprint 50)
-- Create date: 01 March 2023
-- Description:	5641 - Questionnaire List Report
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityQuestionnareAssessmentMethodList]
	-- Add the parameters for the stored procedure here

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT * FROM MDQuestionnareAssesmentMethod
END
GO
