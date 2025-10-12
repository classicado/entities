USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSupplierCommodityAssessmentDetail]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[DeleteSupplierCommodityAssessmentDetail]
	-- Add the parameters for the stored procedure here
@CommodityQuestionnareAssessmentDetailID int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DELETE FROM [dbo].[CommodityQuestionnareAssessmentDetail]  WHERE CommodityQuestionnareAssessmentDetailID = @CommodityQuestionnareAssessmentDetailID
END
GO
