USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetUserSecurityQuestions]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-12-02
-- Description:	Get User OTP details for support purposes
-- Usage:		EXEC dbo.[SPTGetUserSecurityQuestions] 2
-- =============================================
CREATE PROCEDURE [dbo].[SPTGetUserSecurityQuestions] 
	@UserID INT
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SELECT
         [Question]
        ,[UserValue]
    FROM
        [dbo].[UserQuestionPool] uqp WITH (NOLOCK)
    INNER JOIN [dbo].[LinkUserQuestionPool] lu WITH (NOLOCK) ON uqp.[UserQuestionPoolID] = lu.[UserQuestionPoolID]
    WHERE
        lu.[UserID] = @UserID;
END
GO
