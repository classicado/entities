USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkUserQuestionPool]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkUserQuestionPool
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkUserQuestionPool]
(
    @UserID int,
    @UserQuestionPoolID int,
    @UserValue varchar(1000)    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkUserQuestionPool] WITH(NOLOCK) WHERE UserID = @UserID AND UserQuestionPoolID = @UserQuestionPoolID)
BEGIN

INSERT INTO [dbo].[LinkUserQuestionPool]
(
    [UserValue],
    [UserID],
	[UserQuestionPoolID]
)
VALUES
(
    @UserValue,
    @UserID,
	@UserQuestionPoolID
)

END
ELSE
BEGIN

UPDATE [dbo].[LinkUserQuestionPool]
SET
    [UserValue] = @UserValue
    
WHERE
    UserID = @UserID AND 
    UserQuestionPoolID = @UserQuestionPoolID

END
END
GO
