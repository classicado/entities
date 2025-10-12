USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdatePasswordHistory]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a PasswordHistory
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdatePasswordHistory]
(
@PasswordHistoryID int,
@UserID int,
@Password Nvarchar(max),
@CreateDate datetime,
@PasswordHistoryIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@PasswordHistoryID = 0)
BEGIN

INSERT INTO [dbo].[PasswordHistory]
(
    [UserID],
    [Password],
    [CreateDate]
    
)
VALUES
(
    @UserID,
    @Password,
    @CreateDate
    
)

SET @PasswordHistoryIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[PasswordHistory]
SET
    [UserID] = @UserID,
    [Password] = @Password,
    [CreateDate] = @CreateDate
    
WHERE
    PasswordHistoryID = @PasswordHistoryID

SET @PasswordHistoryIDOut = @PasswordHistoryID
END
END

GO
