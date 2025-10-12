USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserOTPDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:           POCO Generator
-- Create date:
-- Description:      Selects the details for the specified UserOTP
-- =============================================
CREATE PROCEDURE [dbo].[GetUserOTPDetails] 
	@UserID INT,
	@MDOTPTypeID Int
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP 1
         [UserID]
        ,[OTP]
        ,[OTPCreatedDateTime]
        ,[OTPExpireDateTime]
		,[MDOTPTypeID]
    FROM
        [dbo].[UserOTP] WITH(NOLOCK)
    WHERE
        [UserID] = @UserID
		AND MDOTPTypeID = @MDOTPTypeID
    ORDER BY
        [OTPCreatedDateTime] DESC;
END

GO
