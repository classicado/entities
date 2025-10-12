USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateQuestionnareAssessmentDetailSetup]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[UpdateQuestionnareAssessmentDetailSetup]
-- Add the parameters for the stored procedure here
@SupplierCommodityQuestionnareID int,
@CommodityQuestionnareAssessmentDetailID int,
@Description nvarchar(250),
@LoggedInUser int,
@MDMDQuestionnareAssesmentMethodID int,
@ProvideEvidence bit,
@AssessmentDate Datetime = null 

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

				UPDATE [dbo].[CommodityQuestionnareAssessmentDetail]
					   SET 
					       [Description] = @Description
						  ,[EditUserID] = @LoggedInUser
						  ,[EditDate] = getdate()
						  ,[MDMDQuestionnareAssesmentMethodID] = @MDMDQuestionnareAssesmentMethodID
						  ,[IsActive] = 1
						  ,[IsDeleted] = 0
						  ,[IsDefault] = 0
						  ,[ProvideEvidence] = @ProvideEvidence
			  WHERE	CommodityQuestionnareAssessmentDetailID = @CommodityQuestionnareAssessmentDetailID

			  IF (@AssessmentDate IS NOT NULL)
			     BEGIN 
				   UPDATE [dbo].[SupplierCommodityQuestionnare] 
						SET [QuestionnareEndDate] = @AssessmentDate , [EditUserID] = @LoggedInUser, EditDate = GETDATE()  WHERE [SupplierCommodityQuestionnareID] = @SupplierCommodityQuestionnareID

				 END
			  ELSE 
			     BEGIN 
				     UPDATE [dbo].[SupplierCommodityQuestionnare] 
						SET [EditUserID] = @LoggedInUser, EditDate = GETDATE()  WHERE [SupplierCommodityQuestionnareID] = @SupplierCommodityQuestionnareID
				 END
			    
			
END
GO
