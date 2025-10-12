USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityQuestionnareQuestionsCheckDupplicate]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetCommodityQuestionnareQuestionsCheckDupplicate]
	-- Add the parameters for the stored procedure here
@SupplierCommodityQuestionnareID int = 0,
@Description [varchar](250) = '',
@MDMDQuestionnareAssesmentMethodID int = 0
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	SELECT [CommodityQuestionnareAssessmentDetailID]
		  ,[SupplierCommodityQuestionnareID]
		  ,[Description]
		  ,[CreatedUserID]
		  ,[CreatedDate]
		  ,[EditUserID]
		  ,[EditDate]
		  ,[StartRating]
		  ,[Yes_No]
		  ,[Quantity]
		  ,[RatingComments]
		  ,[MDMDQuestionnareAssesmentMethodID]
		  ,asd.[IsActive]
		  ,asd.[IsDeleted]
		  ,metd.Name
		  ,asd.[IsDefault]
	  FROM [dbo].[CommodityQuestionnareAssessmentDetail] asd 
	  INNER JOIN [dbo].[MDQuestionnareAssesmentMethod] metd ON asd.MDMDQuestionnareAssesmentMethodID = metd.MDQuestionnareAssesmentMethodID
	  WHERE SupplierCommodityQuestionnareID = @SupplierCommodityQuestionnareID
	  AND UPPER([Description]) =  UPPER(@Description)
	  AND [MDMDQuestionnareAssesmentMethodID] = @MDMDQuestionnareAssesmentMethodID
	  AND asd.[IsDeleted] = 0
 END
GO
