USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AuthoriseSupplierCommodityQuestionnare]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AuthoriseSupplierCommodityQuestionnare]
	-- Add the parameters for the stored procedure here
@LoggedInUserID int,
@SupplierCommodityQuestionnareID int,
@ApprovalValue as  nvarchar(20),
@Comments nvarchar(250) = '',
@MDRejectionReasonID int = 0
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	UPDATE [dbo].[SupplierCommodityQuestionnare]
			   SET
				   [EditUserID] =@LoggedInUserID
				  ,[EditDate] = getdate()
				  ,[AuthorisedBy] = @LoggedInUserID
				  ,[AuthorisedDate] =  getdate()
				  ,[MDQuestionaireStatusID] = (SELECT TOP 1 MDQuestionaireStatusID FROM MDQuestionaireStatus WHERE EventCode = @ApprovalValue)
				  ,[MDSupplierCommodityQuestionarerRejectionReasonID] = @MDRejectionReasonID
				WHERE SupplierCommodityQuestionnareID  = @SupplierCommodityQuestionnareID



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
						  ,[EditUserID]
						  ,[EditDate]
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

					  INSERT INTO [dbo].[SupplierCommodityQuestionnareComment]
								([CreatedUserId]
								,[CreatedDate]
								,[IsActive]
								,[Deleted]
								,[Comment]
								,[SupplierCommodityQuestionnareID])
							VALUES
								(@LoggedInUserID
								,GETDATE()
								,1
								,0
								,@Comments
								,@SupplierCommodityQuestionnareID)
			
END
GO
