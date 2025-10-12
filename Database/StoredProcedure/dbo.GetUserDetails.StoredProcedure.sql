USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects the details for the specified User
-- Usage:		EXEC [dbo].[GetUserDetailsByEmail] 'wickus.odendaal@avanade.com'
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/02/28
-- Description:	Added column [IsInternationalCellNo]
-- =============================================
-- Change History --
-- Aurthor: Ndamu Savhase
-- Create date: 06/06/2016
-- Description: Addes columns [IsFraudMsgAccepted] and [FraudMsgAcceptedDate]
-- =============================================
-- Change History --
-- Aurthor: Ndamu Savhase
-- Create date: 04/07/2016
-- Description: Addes columns [IsProcessRegAccepted]
--=============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/09/07
-- Description:	Removed column [IsInternationalCellNo]
--=============================================
-- Change History --
-- Author:		Emmanuel Kgatla
-- Create date: 2019/11/14
-- Description:	Added columns [IsPhishingMsgAccepted] and  [PhishingMsgAcceptedDate]
--=============================================
-- Change History --
-- Author:		Johnty Maake
-- Create date: 2022/11/29
-- Description:	Added columns [isPushNotificationAccepted] and  [PushNotificationDate]
--=============================================
CREATE PROCEDURE [dbo].[GetUserDetails]
	@UserID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		 [UserID]
		,[UserIdentity]
		,[Password]
		,[LockoutEnabled]
		,[LoginRetry]
		,[LoginTime]
		,[IsActive]
		,[SuspendTime]
		,[SuspendCount]
		,[CreateDate]
		,[EditDate]
		,ISNULL([IsAccountVerified], 0) [IsAccountVerified]
		,ISNULL([TermsConditionsId], 0) [TermsConditionsId]
		,[TermsConditionsAcceptedDate]
		,[IsTermsAndConditionsAccepted]
		,ISNULL([IsFraudMsgAccepted], 0) [IsFraudMsgAccepted]
		,FraudMsgAcceptedDate
		,[IsProcessRegAccepted]
		,[PhishingMsgAcceptedDate]
		,[IsPhishingMsgAccepted]
		,[SecurityTipsDate]
		,[isSecurityTipsAccepted]
		,(Select count(*)  from LinkUserRole lur with(nolock) INNER JOIN UserRole ur with(nolock) on ur.RoleID = lur.RoleID where lur.UserID = @UserID and ur.RoleID <> 5 and ur.IsOoSRole = 1  )  as UIOosUserRolesCount
	FROM
        dbo.[User] WITH(NOLOCK)
	WHERE
		[UserID] = @UserID;
END
GO
