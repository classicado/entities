USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkUserQuestionPoolAllForUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified LinkUserQuestionPool
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkUserQuestionPoolAllForUser]
(
    @UserID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM LinkUserQuestionPool
    WHERE
        UserID = @UserID
        

END

GO
