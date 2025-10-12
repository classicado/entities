USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserInboxCounts]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetUserInboxCounts]
(
	@UserID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    SELECT
		(
			SELECT Count(1) FROM UserInbox WHERE UserID = @UserID AND IsRead = 1
		) AS [Read],
		(
			SELECT Count(1) FROM UserInbox WHERE UserID = @UserID AND IsRead = 0
		) AS [Unread]
END
GO
