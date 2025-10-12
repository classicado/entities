USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestActionWorkflowValidation]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-08
-- Description:	Get Request Action workflow validation
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestActionWorkflowValidation]
	@RequestActionID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    SELECT
		 A.[RequestActionID]
		--,A.[Name]
		,D.[IsRequired]
		,D.[OnFailContinue]
		,E.[Name]
	FROM [dbo].[MDRequestAction] A WITH(NOLOCK)
	INNER JOIN [dbo].[LinkSubsetAction] B WITH(NOLOCK) ON B.[RequestActionID] = A.[RequestActionID]
	INNER JOIN [dbo].[RequestSubset] C WITH(NOLOCK) ON C.[RequestSubsetID] = B.[RequestSubsetID]
	INNER JOIN [dbo].[LinkSystemVerification] D WITH(NOLOCK) ON D.[SystemSubsetID] = C.[RequestSubsetID]
	INNER JOIN [dbo].[SystemVerification] E WITH(NOLOCK) ON E.[SystemVerificationID] = D.[SystemVerificationID]
	WHERE 
		A.[RequestActionID] = @RequestActionID 
		AND A.[IsActive] = 1;
END

GO
