USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckPasswordUsedBefore]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/05/01
-- Description:	Checks if the users password has been used before
-- =============================================
CREATE PROCEDURE [dbo].[CheckPasswordUsedBefore]
(
	@UserID Int,
	@Password NVarchar(Max),
	@PasswordHistoryConfig Int,
	@PasswordUsed Bit Output
)
AS
BEGIN
	SET NOCOUNT ON;

	CREATE TABLE #PasswordHIstoryLimit
	(
		[Password] Nvarchar(Max)
	)

	INSERT INTO #PasswordHIstoryLimit([Password])
	SELECT TOP (@PasswordHistoryConfig)
		[Password]
	FROM
		PasswordHistory WITH(NOLOCK)
	WHERE
		UserID = @UserID
	ORDER BY
		CreateDate Desc

    IF EXISTS (
		SELECT  1
		FROM
			#PasswordHIstoryLimit
		WHERE
			[Password] = @Password
	)
	BEGIN
		SET @PasswordUsed = 1
	END
	ELSE BEGIN
		SET @PasswordUsed = 0
	END
END


GO
