USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateUserQuestionPool]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a UserQuestionPool
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateUserQuestionPool]
(
    @UserQuestionPoolID int,
    @Question varchar(1000),
    @UserQuestionPoolIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@UserQuestionPoolID = 0)
BEGIN

INSERT INTO [dbo].[UserQuestionPool]
(
    [Question]
    
)
VALUES
(
    @Question
    
)

SET @UserQuestionPoolIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[UserQuestionPool]
SET
    [Question] = @Question
    
WHERE
    UserQuestionPoolID = @UserQuestionPoolID
    

SET @UserQuestionPoolIDOut = @UserQuestionPoolID

END
END
GO
