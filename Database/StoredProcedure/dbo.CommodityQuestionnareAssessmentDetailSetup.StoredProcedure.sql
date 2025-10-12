USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CommodityQuestionnareAssessmentDetailSetup]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[CommodityQuestionnareAssessmentDetailSetup]
	-- Add the parameters for the stored procedure here
@SupplierCommodityQuestionnareID int,
@Description [varchar](250) NULL,
@LoggedInUser int,
@MDMDQuestionnareAssesmentMethodID int,
@IsDefault bit,
@ProvideEvidence bit,
@AssessmentDate Datetime = null 
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	INSERT INTO [dbo].[CommodityQuestionnareAssessmentDetail]
			   ([SupplierCommodityQuestionnareID]
			   ,[Description]
			   ,[CreatedUserID]
			   ,[CreatedDate]
			   ,[MDMDQuestionnareAssesmentMethodID]
			   ,[IsActive]
			   ,[IsDeleted]
			   ,[IsDefault]
			   ,[ProvideEvidence])
		 VALUES
			   (@SupplierCommodityQuestionnareID
			   ,@Description
			   ,@LoggedInUser
			   ,GETDATE()
			   ,@MDMDQuestionnareAssesmentMethodID
			   ,1
			   ,0
			   ,@IsDefault
			   ,@ProvideEvidence)

		IF EXISTS (SELECT COUNT(*) FROM [dbo].[CommodityQuestionnareAssessmentDetail] WHERE SupplierCommodityQuestionnareID > 1)
			BEGIN
			    UPDATE SupplierCommodityQuestionnare 
					SET EditUserID = @LoggedInUser, EditDate = GETDATE(), 
					QuestionnareEndDate = (case when @AssessmentDate is null then QuestionnareEndDate else @AssessmentDate end)  
					WHERE  SupplierCommodityQuestionnareID = @SupplierCommodityQuestionnareID
			END
END
GO
