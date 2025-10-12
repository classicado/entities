USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkUserQuestionPoolDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkUserQuestionPool
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkUserQuestionPoolDetails]
(
    @UserID int,
    @UserQuestionPoolID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [UserID],
        [UserQuestionPoolID],
        [UserValue]
        
	FROM
        [LinkUserQuestionPool] WITH(NOLOCK)
	WHERE
		UserID = @UserID AND 
        UserQuestionPoolID = @UserQuestionPoolID
        
END
GO
