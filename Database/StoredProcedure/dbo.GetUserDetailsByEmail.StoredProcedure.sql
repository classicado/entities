USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserDetailsByEmail]    Script Date: 2025-10-12 12:09:44 PM ******/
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
--=============================================
-- Change History --
-- Author:		Johnty Maake
-- Create date: 2022/12/07
-- Description:	Added columns [isPushNotificationAccepted] and  [PushNotificationDate]
--=============================================
CREATE PROCEDURE [dbo].[GetUserDetailsByEmail]
	@Email VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         C.[ContactDetailsID]
        ,C.[RequestContactID]
        ,C.[Email]
        ,C.[Name]
        ,C.[Surname]
        ,C.[TelephoneNumber]
        ,C.[CellphoneNumber]
        ,C.[FaxNumber]
        ,C.[TollFreeNumber]
        ,C.[WebsiteAddress]
        ,C.[CreatedUserID]
        ,C.[CreateDate]
        ,C.[EditUserID]
        ,C.[EditDate]
        ,ISNULL(C.[IDTypeID], 0) [IDTypeID]
        ,C.[SAIDNumber]
        ,C.[ForeignIDNumber]
        ,C.[ForeignPassportNumber]
        ,C.[WorkPermit]
        ,U.[UserID]
        ,U.[UserIdentity]
        ,U.[Password]
        ,U.[LockoutEnabled]
        ,U.[LoginRetry]
        ,U.[LoginTime]
        ,U.[IsActive]
        ,U.[SuspendTime]
        ,U.[SuspendCount]
        ,U.[CreateDate]
        ,U.[EditDate]
        ,U.[IsAccountVerified]
		,ISNULL(T.[TermsConditionsId], 0) [TermsConditionsId]
		,U.[IsTermsAndConditionsAccepted]
		,U.[TermsConditionsAcceptedDate]
		,U.[IsFraudMsgAccepted]
		,U.[FraudMsgAcceptedDate]
		,U.[IsProcessRegAccepted]
		,U.[IsPhishingMsgAccepted]
		,U.[PhishingMsgAcceptedDate],
	    ISNULL(U.[isSecurityTipsAccepted], 0) [isSecurityTipsAccepted],
		ISNULL(U.[SecurityTipsDate], 0) [SecurityTipsDate],		 
        (Select count(*)  from LinkUserRole lur with(nolock) INNER JOIN UserRole ur with(nolock) on ur.RoleID = lur.RoleID where lur.UserID = C.[UserID] and ur.RoleID <> 5 and ur.IsOoSRole = 1  )  as UIOosUserRolesCount
    FROM
        [dbo].[ContactDetails] C WITH (NOLOCK)
		INNER JOIN [dbo].[User] U WITH (NOLOCK) ON U.[UserID] = C.[UserID]
		LEFT JOIN [dbo].[MDTermsConditions] T WITH(NOLOCK) ON T.[TermsConditionsId] = U.[TermsConditionsId]
    WHERE
        C.[Email] = @Email;
END
GO
