USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateUserOTP]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:           POCO Generator
-- Create date:
-- Description:      Inserts or updates a UserOTP
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateUserOTP]
(
@UserID int,
@OTP int,
@OTPCreatedDateTime datetime,
@OTPExpireDateTime datetime,
@MDOTPTypeID Int = 1
)
AS
BEGIN
       SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS (SELECT 1 FROM [UserOTP] WITH(NOLOCK) WHERE UserID = @UserID AND MDOTPTypeID = @MDOTPTypeID)
BEGIN

INSERT INTO [dbo].[UserOTP]
(
    [UserID],
    [OTP],
    [OTPCreatedDateTime],
    [OTPExpireDateTime],
    [MDOTPTypeID]
)
VALUES
(
    @UserID,
    @OTP,
    @OTPCreatedDateTime,
    @OTPExpireDateTime,
    @MDOTPTypeID
)

END
ELSE
BEGIN

UPDATE [dbo].[UserOTP]
SET
    [OTP] = @OTP,
    [OTPCreatedDateTime] = @OTPCreatedDateTime,
    [OTPExpireDateTime] = @OTPExpireDateTime
    
WHERE
   UserID  = @UserID
   AND MDOTPTypeID = @MDOTPTypeID

END
END
GO
