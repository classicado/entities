USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestIndustryClassificationList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/07
-- Description:	Get the active supplier industry classification request details
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestIndustryClassificationList]
	@RequestID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	    A.[RequestIndustryClassificationID]
	   ,A.[RequestSupplierIdentificationID]
	   ,A.[MDIndustryClassificationID]
	   ,A.[PercentageRanking]
	   ,A.[CoreIndustryIndicator]
	   ,A.[CreatedUserID]
	   ,A.[CreatedDate]
	   ,A.[EditUserID]
	   ,A.[EditDate]
	   ,B.[RequestStateID]
	FROM [dbo].[RequestIndustryClassification] A WITH(NOLOCK)
	INNER JOIN [dbo].[RequestDetail] B WITH(NOLOCK) ON B.[RequestDetailID] = A.[RequestDetailID]
	INNER JOIN [dbo].[Request] C WITH(NOLOCK) ON C.[RequestID] = [B].[RequestID]
												AND C.[RequestID] = @RequestID
												AND C.[RequestStateID] <> 5;
END
GO
