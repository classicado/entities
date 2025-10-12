USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetPasswordHistoryDetailsByPassword]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects the details for the specified PasswordHistory using the curent password and user id
-- =============================================
CREATE PROCEDURE [dbo].[GetPasswordHistoryDetailsByPassword]
(
	@UserID int,
	@Password NVarchar(Max)
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT TOP 1
        PasswordHistoryID,
        UserID,
        Password,
        CreateDate
	FROM
        PasswordHistory  WITH(NOLOCK)
	WHERE
		UserID = @UserID
		AND [Password] = @Password
	ORDER BY
		CreateDate Desc
END


GO
