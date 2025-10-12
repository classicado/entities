USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a User
-- =============================================
-- Change History --
-- Author:		Emmanuel Kgatla
-- Modified date:
-- Description:	Add phishing awareness fields
-- =============================================
-- Change History --
-- Author:		Johnty Maake
-- Modified date: 2022/12/07
-- Description:	Add push notification fields
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateUser]
     @UserID INT
    ,@UserIdentity UNIQUEIDENTIFIER
    ,@Password VARCHAR(100)
    ,@LockoutEnabled BIT
    ,@LoginRetry INT
    ,@LoginTime DATETIME
    ,@IsActive BIT
    ,@SuspendTime DATETIME
    ,@SuspendCount INT
    ,@CreateDate DATETIME
    ,@EditDate DATETIME
    ,@IsAccountVerified BIT
	,@TermsConditionsId INT
	,@IsTermsAndConditionsAccepted BIT = 0
	,@TermsConditionsAcceptedDate DATETIME = '1900-01-01'
	,@IsFraudMsgAccepted BIT = 0
	,@FraudMsgAcceptedDate DATETIME = '1900-01-01'
	,@IsPhishingMsgAccepted BIT = 0
	,@PhishingAcceptedDate DATETIME = '1900-01-01'
	,@IsProcessRegAccepted BIT = 0,
	 @SecurityTipsDate DATETIME = '1900-01-01',
     @isSecurityTipsAccepted BIT = 0
    ,@UserIDOut INT OUTPUT
AS
    BEGIN
        SET NOCOUNT ON;

		--Check to insert
        IF (@UserID = 0)
            BEGIN
                INSERT  INTO [dbo].[User]
					([UserIdentity]
					,[Password]
					,[LockoutEnabled]
					,[LoginRetry]
					,[LoginTime]
					,[IsActive]
					,[SuspendTime]
					,[SuspendCount]
					,[CreateDate]
					,[EditDate]
					,[IsAccountVerified]
					,[TermsConditionsId]
					,[IsTermsAndConditionsAccepted]
					,[TermsConditionsAcceptedDate]
					,[IsFraudMsgAccepted]
					,[FraudMsgAcceptedDate]
					,[IsPhishingMsgAccepted]
					,[PhishingMsgAcceptedDate]
					,[IsProcessRegAccepted],
					 [SecurityTipsDate],
					 [isSecurityTipsAccepted]
					)
                VALUES
					(@UserIdentity
					,@Password
					,@LockoutEnabled
					,@LoginRetry
					,@LoginTime
					,@IsActive
					,@SuspendTime
					,@SuspendCount
					,@CreateDate
					,@EditDate
					,@IsAccountVerified
					,@TermsConditionsId
					,@IsTermsAndConditionsAccepted
					,@TermsConditionsAcceptedDate
					,@IsFraudMsgAccepted
					,@FraudMsgAcceptedDate
					,@IsPhishingMsgAccepted
					,@PhishingAcceptedDate
					,@IsProcessRegAccepted,
					 @SecurityTipsDate,
					 @isSecurityTipsAccepted
					);

                SET @UserIDOut = SCOPE_IDENTITY();
            END
        ELSE
            BEGIN
                UPDATE
                    [dbo].[User]
                SET
                    [UserIdentity] = @UserIdentity
                   ,[Password] = @Password
                   ,[LockoutEnabled] = @LockoutEnabled
                   ,[LoginRetry] = @LoginRetry
                   ,[LoginTime] = @LoginTime
                   ,[IsActive] = @IsActive
                   ,[SuspendTime] = @SuspendTime
                   ,[SuspendCount] = @SuspendCount
                   ,[CreateDate] = @CreateDate
                   ,[EditDate] = @EditDate
                   ,[IsAccountVerified] = @IsAccountVerified
				   ,[TermsConditionsId] = @TermsConditionsId
				   ,[IsTermsAndConditionsAccepted] = @IsTermsAndConditionsAccepted
				   ,[TermsConditionsAcceptedDate] = @TermsConditionsAcceptedDate
				   ,[IsFraudMsgAccepted] = @IsFraudMsgAccepted
				   ,[FraudMsgAcceptedDate] = @FraudMsgAcceptedDate
				   ,[IsPhishingMsgAccepted] = @IsPhishingMsgAccepted
				   ,[PhishingMsgAcceptedDate] = @PhishingAcceptedDate
				   ,[IsProcessRegAccepted] = @IsProcessRegAccepted,
				    [SecurityTipsDate] = @SecurityTipsDate,
					[isSecurityTipsAccepted] = @isSecurityTipsAccepted
                WHERE
                    UserID = @UserID;

                SET @UserIDOut = @UserID;
            END
    END
GO
