USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserQuestionPoolDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified UserQuestionPool
-- =============================================
CREATE PROCEDURE [dbo].[GetUserQuestionPoolDetails]
(
    @UserQuestionPoolID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [UserQuestionPoolID],
        [Question]
        
	FROM
        [UserQuestionPool] WITH(NOLOCK)
	WHERE
		UserQuestionPoolID = @UserQuestionPoolID
        
END
GO
