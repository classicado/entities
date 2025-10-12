USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDPreLoadedBankAccountVerifiedList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDPreLoadedBankAccountVerifiedList]
(
	@IDNumber Varchar(50),
	@OoSNumber Varchar(36)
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
		((@IDNumber = IDNumber AND @IDNumber != '') OR (@OoSNumber = OoSNumber AND @OoSNumber != ''))
		AND AccountStatus = 'V'
END
GO
