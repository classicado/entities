USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserDetailsByIDNo]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects the details for the specified User
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/02/28
-- Description:	Added column [IsInternationalCellNo]
-- =============================================
-- Change History --
-- Author:		Ndamu Savhase
-- Create date: 2016/07/04
-- Description:	Added column [IsFraudMsgAccepted],[FraudMsgAcceptedDate],[IsProcessRegAccepted]
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/09/07
-- Description:	Removed column [IsInternationalCellNo]
-- =============================================
CREATE PROCEDURE [dbo].[GetUserDetailsByIDNo]
	 @IDTypeID INT
    ,@SAIDNumber VARCHAR(50)
    ,@ForeignIDNumber VARCHAR(50)
    ,@ForeignPassportNumber VARCHAR(50)
    ,@WorkPermit VARCHAR(50) = NULL
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @IDType Varchar(500);
	SELECT @IDType = [Code] FROM [dbo].[MDIDType] WITH(NOLOCK) WHERE [IDTypeID] = @IDTypeID;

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
		U.isSecurityTipsAccepted,
		U.SecurityTipsDate
		,(Select count(*)  from LinkUserRole lur with(nolock) INNER JOIN UserRole ur with(nolock) on ur.RoleID = lur.RoleID where lur.UserID = C.[UserID] and ur.RoleID <> 5 and ur.IsOoSRole = 1  )  as UIOosUserRolesCount
	FROM
        [ContactDetails] C WITH(NOLOCK)
		INNER JOIN [User] U  WITH(NOLOCK) ON U.[UserID] = C.[UserID]
		LEFT JOIN [dbo].[MDTermsConditions] T WITH(NOLOCK) ON T.[TermsConditionsId] = U.[TermsConditionsId]
	WHERE
		C.[IDTypeID] = @IDTypeID
		AND ((@IDType = '001' AND C.[SAIDNumber] = @SAIDNumber)
			 OR
			 (@IDType = '002' AND C.[ForeignIDNumber] = @ForeignIDNumber)
			 OR
			 (@IDType = '003' AND C.[ForeignPassportNumber] = @ForeignPassportNumber)
			);
END
GO
