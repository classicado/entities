USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDPreLoadedBankAccountChangedTodayList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Gets a list of pre-loaded bank accounts added or changed on a certain day
-- =============================================
CREATE PROCEDURE [dbo].[GetMDPreLoadedBankAccountChangedTodayList]
(
	@CurrentDate DateTime
)
AS
BEGIN
	SET NOCOUNT ON;

    SELECT
		PreLoadedBankAccountID
		,IDNumber
		,OoSNumber
		,OoSType
		,IsVerified
		,Title
		,Initials
		,FirstName
		,LastNameCompanyName
		,BankCode
		,BranchName
		,BranchNumber
		,AccountType
		,AccountNumber
		,AccountStatus
		,ReasonCode
		,CreatedDate
		,EditDate
		,BankVerificationStatusID
		,BankVerificationStatusID2
	FROM
		[MDPreLoadedBankAccounts]
	WHERE
		CONVERT(VARCHAR(50), EditDate, 111) = CONVERT(VARCHAR(50), @CurrentDate, 111)
		AND (AccountStatus = 'V' OR AccountStatus = 'I')
END
GO
