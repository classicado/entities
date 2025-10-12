USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CreateSupplierCommodityQuestionnareFromExisting]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[CreateSupplierCommodityQuestionnareFromExisting]
@CommodityID int,
@SupplierCommodityQuestionnareId int,
@LoggedInUserID int,
@QuestionnareEndDate datetime,
@GovermentID int
AS
BEGIN
		-- SET NOCOUNT ON added to prevent extra result sets from
		-- interfering with SELECT statements.
		SET NOCOUNT ON;

			-- Insert statements for procedure here
		DECLARE @QuestionnareNumber nvarchar(20) 
	
	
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
					,1
					,@GovermentID
					,0
					,1)

			DECLARE @QuestionnareID int = @@IDENTITY
		
			--INSERT Assessment detailed line
			INSERT INTO [dbo].[CommodityQuestionnareAssessmentDetail]
						([SupplierCommodityQuestionnareID]
						,[Description]
						,[CreatedUserID]
						,[CreatedDate]
						,[StartRating]
						,[Yes_No]
						,[Quantity]
						,[RatingComments]
						,[MDMDQuestionnareAssesmentMethodID]
						,[IsActive]
						,[IsDeleted]
						,[IsDefault])
			SELECT 
						@QuestionnareID
						,[Description]
						,@LoggedInUserID
						,GETDATE()
						,[StartRating]
						,[Yes_No]
						,[Quantity]
						,[RatingComments]
						,[MDMDQuestionnareAssesmentMethodID]
						,[IsActive]
						,[IsDeleted]
						,[IsDefault]
			FROM [dbo].[CommodityQuestionnareAssessmentDetail]
			WHERE [SupplierCommodityQuestionnareID] = @SupplierCommodityQuestionnareId

			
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
					  WHERE SupplierCommodityQuestionnareID  = @QuestionnareID


			IF OBJECT_ID('tempdb..#QuestionnareList2') IS NOT NULL
			DROP TABLE #QuestionnareList2;
					 
			

			SELECT scq.SupplierCommodityQuestionnareID, Count(*) as 'Number Of Questions' 
					INTO #QuestionnareList1
					FROM SupplierCommodityQuestionnare scq 
						INNER JOIN [dbo].[CommodityQuestionnareAssessmentDetail] cqadt 
						ON scq.SupplierCommodityQuestionnareID = cqadt.SupplierCommodityQuestionnareID											
						GROUP BY scq.SupplierCommodityQuestionnareID
				


			SELECT 
								commodity.CommodityID AS CommodityID,
								commodity.Code AS CommodityCode,
								commodity.Name AS CommodityName
								,scq.SupplierCommodityQuestionnareID
								,scq.QuestionnareNumber
								,scq.CommodityID
								,convert(date,scq.CreatedDate , 103) AS CreatedDates
								,gov.Name as OrganOfState
								,scq.QuestionnareEndDate
								,scq.MDQuestionaireStatusID
		    					,qs.Name as QuestionnareStatus
								,scq.SupplierCommodityQuestionnareID	
								,qc.[Number Of Questions] as Ques
								,scq.QuestionnareNumber
			FROM dbo.MDCommoditySegment AS segment
			INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
			INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
			INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
			INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
			INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
			INNER JOIN MDGovernmentType gov ON gov.GovernmentTypeID = scq.MDGovermentID
			INNER JOIN #QuestionnareList1 qc on qc.SupplierCommodityQuestionnareID = scq.SupplierCommodityQuestionnareID 
			WHERE scq.[SupplierCommodityQuestionnareID] = @QuestionnareID		

END
GO
