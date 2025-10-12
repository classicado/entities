USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckCommodityQuestionnare]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[CheckCommodityQuestionnare] 
@OptionID int,
@CommodityID int = 0, 
@QuestionnareNumber VARCHAR(20) = '',
@GovermentID int = 0

AS
     BEGIN
            SET NOCOUNT ON;
			SELECT segment.CommoditySegmentID AS SegmentID,
									segment.Code AS SegmentCode,
											segment.Name AS SegmentName,
											family.CommodityFamilyID AS FamilyID,
											family.Code AS FamilyCode,
											family.Name AS FamilyName,
											class.CommodityClassID AS ClassID,
											class.Code AS ClassCode,
											class.Name AS ClassName,
											commodity.CommodityID AS CommodityID,
											commodity.Code AS CommodityCode,
											commodity.Name AS CommodityName
											,scq.SupplierCommodityQuestionnareID
											,scq.QuestionnareNumber
											,scq.CommodityID
											,scq.CreatedUserID
											,convert(date,scq.CreatedDate , 103) AS CreatedDates
											,scq.CreatedDate
											,scq.EditUserID
											,scq.EditDate
											,scq.AuthorisedBy
											,cx.Email as CreatedByUser
											,scq.AuthorisedDate
											,scq.QuestionnareEndDate
											,scq.MDQuestionaireStatusID
											,qs.Name
											,scq.MDSupplierCommodityQuestionarerRejectionReasonID
											,scq.IsActive
											,qs.Name as QuestionnareStatus
			FROM dbo.MDCommoditySegment AS segment
			INNER JOIN dbo.MDCommodityFamily AS family ON family.SegmentID = segment.CommoditySegmentID
			INNER JOIN MDCommodityClass AS class ON class.FamilyID = family.CommodityFamilyID
			INNER JOIN dbo.MDCommodity AS commodity ON commodity.ClassID = class.CommodityClassID
			INNER JOIN SupplierCommodityQuestionnare scq ON commodity.CommodityID = scq.CommodityID
			INNER JOIN MDQuestionaireStatus qs ON scq.MDQuestionaireStatusID = qs.MDQuestionaireStatusID
			INNER JOIN ContactDetails cx ON cx.UserID = scq.CreatedUserID 
			WHERE scq.QuestionnareNumber = (CASE WHEN @QuestionnareNumber ='' THEN scq.QuestionnareNumber ELSE @QuestionnareNumber END)							
			AND (commodity.CommodityID = (CASE WHEN @CommodityID = 0 THEN  commodity.CommodityID ELSE @CommodityID END))
			AND scq.MDGovermentID = (CASE WHEN @GovermentID = 0 THEN scq.MDGovermentID ELSE @GovermentID END)
			AND (qs.EventCode  = 'QUESTIONARE_ACTIVE'  OR qs.EventCode  = 'QUESTIONARE_DRAFT' OR QS.EventCode ='QUESTIONARE_REVISE')

END;
GO
