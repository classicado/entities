USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CreateSupplierCommodityQuestionnare]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[CreateSupplierCommodityQuestionnare]
@CommodityID int,
@LoggedInUserID int,
@QuestionnareEndDate datetime,
@QuestionaireStatus  nvarchar(20),
@GovermentID int
AS
BEGIN
		-- SET NOCOUNT ON added to prevent extra result sets from
		-- interfering with SELECT statements.
		SET NOCOUNT ON;

			-- Insert statements for procedure here
		DECLARE @QuestionnareNumber nvarchar(20) 
	
		--SET @QuestionnareNumber =  (SELECT  FORMAT(GETDATE(),'yyyyMMdd') + '_' + FORMAT((CASE WHEN (SELECT COUNT(*) FROM [dbo].[SupplierCommodityQuestionnare] WHERE convert(date,CreatedDate , 103) =  convert(date,GETDATE() , 103)) = 0 THEN 1 	
		--ELSE (SELECT COUNT(*) FROM [dbo].[SupplierCommodityQuestionnare] WHERE convert(date,CreatedDate , 103) =  convert(date,GETDATE() , 103)) END), '000') AS "1")

		SET @QuestionnareNumber =  (SELECT  FORMAT(GETDATE(),'yyyyMMdd') + '_' + FORMAT((SELECT COUNT(*) FROM [dbo].[SupplierCommodityQuestionnare] WHERE convert(date,CreatedDate , 103) =  convert(date,GETDATE() , 103)), '000') AS "1")

		INSERT INTO [dbo].[SupplierCommodityQuestionnare]
				   ([QuestionnareNumber]
				   ,[CommodityID]
				   ,[CreatedUserID]
				   ,[CreatedDate]
				   ,[QuestionnareEndDate]
				   ,[MDQuestionaireStatusID]
				   ,[MDGovermentID]
				   ,[IsDeleted]
				   ,[IsActive])
			 VALUES
				   (@QuestionnareNumber
				   ,@CommodityID
				   ,@LoggedInUserID
				   ,GETDATE()
				   ,@QuestionnareEndDate
				   ,(SELECT TOP 1 MDQuestionaireStatusID FROM MDQuestionaireStatus WHERE EventCode = @QuestionaireStatus)
				   ,@GovermentID
				   ,0
				   ,1)

			DECLARE @SupplierCommodityQuestionnareID  INT  =  @@IDENTITY 
	    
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


					  SELECT @SupplierCommodityQuestionnareID as SupplierCommodityQuestionnareID;		
END
GO
