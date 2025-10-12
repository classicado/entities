USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteUserLogin]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified UserLogin
-- =============================================
CREATE PROCEDURE [dbo].[DeleteUserLogin]
(
	@UserID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM UserLogin
    WHERE UserID = @UserID

END

GO
