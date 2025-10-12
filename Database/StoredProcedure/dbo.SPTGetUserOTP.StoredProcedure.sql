USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetUserOTP]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-12-02
-- Description:	Get User OTP details for support purposes
-- Usage:		EXEC dbo.[SPTGetUserOTP] 3
-- =============================================
CREATE PROCEDURE [dbo].[SPTGetUserOTP] 
	@UserID INT,
	@RequestingUserID INT = 0
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	declare @ShowOTP Bit = 0

	if(@RequestingUserID > 0 AND @RequestingUserID IS NOT NULL)
	BEGIN
		if exists(Select 1 from [user] u
			inner join LinkUserRole LU on LU.UserID = U.UserID
			inner join UserRole R on R.RoleID = LU.RoleID
			where u.UserID = @RequestingUserID AND R.EventCode = 'ROLE_SUPPORT_VIEW_OTP')
		BEGIN
			SET @ShowOTP = 1
		END
	END

    SELECT Distinct
		T.Name AS 'OTP Type'
        ,(CASE WHEN @ShowOTP = 1 THEN CAST(U.OTP AS Varchar(50))
		ELSE '*****' END) AS [OTP]
        ,U.[OTPCreatedDateTime] AS 'Created Date'
        ,U.[OTPExpireDateTime] AS 'Expire Date'
    FROM
        [dbo].[UserOTP] U
		INNER JOIN [User] Usr on Usr.UserID = U.UserID
		inner join LinkUserRole LR ON LR.UserID = Usr.UserID
		inner join UserRole R on R.RoleID = LR.RoleID AND R.EventCode <> 'ROLE_CSD_BATCH'
		LEFT JOIN MDOTPType T
		ON T.MDOTPTypeID = U.MDOTPTypeID
    WHERE
        U.[UserID] = @UserID
    ORDER BY
        U.[OTPExpireDateTime] DESC;
END
GO
