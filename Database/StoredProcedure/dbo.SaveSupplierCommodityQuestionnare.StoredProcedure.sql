USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SaveSupplierCommodityQuestionnare]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[SaveSupplierCommodityQuestionnare]
	-- Add the parameters for the stored procedure here
@SupplierCommodityQuestionnareID int,
@MDQuestionaireStatus NVARCHAR(20),
@LoggedInUserID int = 0,
@AssessmentDate datetime

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here

	    UPDATE [dbo].[SupplierCommodityQuestionnare]
			      SET [EditUserID] = @LoggedInUserID
						  ,[EditDate] = GETDATE()
						  ,[QuestionnareEndDate] =  @AssessmentDate
     					  ,[MDQuestionaireStatusID] = (SELECT TOP 1 MDQuestionaireStatusID FROM MDQuestionaireStatus WHERE EventCode  = @MDQuestionaireStatus)
     					  ,[IsDeleted] = 0
						  ,[IsActive] = 1
		 WHERE SupplierCommodityQuestionnareID = @SupplierCommodityQuestionnareID


		 INSERT INTO [dbo].[SupplierCommodityQuestionnareLog]
						   ([SupplierCommodityQuestionnareID]
						   ,[QuestionnareNumber]
						   ,[CommodityID]
						   ,[CreatedUserID]
						   ,[CreatedDate]
						   ,[EditUserID]
						   ,[EditDate]
						   ,[AuthorisedBy]
						   ,[AuthorisedDate]
						   ,[QuestionnareEndDate]
						   ,[MDQuestionaireStatusID]
						   ,[MDGovermentID]
						   ,[MDSupplierCommodityQuestionarerRejectionReasonID]
						   ,[IsDeleted]
						   ,[IsActive])
					SELECT [SupplierCommodityQuestionnareID]
						  ,[QuestionnareNumber]
						  ,[CommodityID]
						  ,[CreatedUserID]
						  ,[CreatedDate]
						  ,@LoggedInUserID
						  ,GETDATE()
						  ,[AuthorisedBy]
						  ,[AuthorisedDate]
						  ,[QuestionnareEndDate]
						  ,[MDQuestionaireStatusID]
						  ,[MDGovermentID]
						  ,[MDSupplierCommodityQuestionarerRejectionReasonID]
						  ,[IsDeleted]
						  ,[IsActive]
					  FROM [dbo].[SupplierCommodityQuestionnare] 
					  WHERE SupplierCommodityQuestionnareID  = @SupplierCommodityQuestionnareID


END
GO
