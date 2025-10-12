USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkUserQuestionPool]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified LinkUserQuestionPool
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkUserQuestionPool]
(
    @UserID int,
    @UserQuestionPoolID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM LinkUserQuestionPool
    WHERE
        UserID = @UserID AND 
        UserQuestionPoolID = @UserQuestionPoolID
        

END
GO
