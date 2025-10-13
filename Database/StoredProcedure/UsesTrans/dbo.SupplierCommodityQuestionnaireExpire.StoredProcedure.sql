USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SupplierCommodityQuestionnaireExpire]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[SupplierCommodityQuestionnaireExpire]

AS
BEGIN
    SET NOCOUNT ON;

		BEGIN TRANSACTION;


		DECLARE @SupplierCommodityQuestionnaireID int = 0;
		DECLARE @MDQuestionnaireStatusID int;



		SELECT  
				ROW_NUMBER() OVER(ORDER BY sr.SupplierCommodityQuestionnareID) as rowNumber
				,sr.SupplierCommodityQuestionnareID
		INTO #SupplierCommodityQuestionnaireTemp
		FROM SupplierCommodityQuestionnare sr
		WHERE DATEDIFF(d,SR.QuestionnareEndDate , GETDATE()) >= 0;


	    DECLARE  @index int =0, @max int
		SET  @max = (select max(rowNumber) from #SupplierCommodityQuestionnaireTemp)

		WHILE (@index < @max)
				BEGIN
						SET @index = @index + 1

						SELECT @SupplierCommodityQuestionnaireID = SupplierCommodityQuestionnareID  FROM #SupplierCommodityQuestionnaireTemp WHERE rowNumber = @index

						UPDATE SupplierCommodityQuestionnare
						SET MDQuestionaireStatusID  = (
															  SELECT MDQuestionaireStatusID
															  FROM MDQuestionaireStatus 
															  WHERE EventCode = 'QUESTIONARE_EXPIRED'
													 ),					
						EditDate  = GETDATE(),
						EditUserID =  (SELECT TOP 1 UserID  from ContactDetails where Email ='csd.reverifybatch@treasury.gov.za')
						WHERE SupplierCommodityQuestionnareID = @SupplierCommodityQuestionnaireID;


					    ------------Insert into log-------------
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
						  ,(SELECT TOP 1 UserID  from ContactDetails where Email ='csd.reverifybatch@treasury.gov.za')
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
					  WHERE SupplierCommodityQuestionnareID  = @SupplierCommodityQuestionnaireID
					   
				END 
		

		DROP TABLE  #SupplierCommodityQuestionnaireTemp
			   


		COMMIT TRANSACTION;
END
GO
