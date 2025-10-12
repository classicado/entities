USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDPreLoadedBankAccountDetailsByIDNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDPreLoadedBankAccountDetailsByIDNumber]
(
	@IDNumber Varchar(50),
	@OoSNumber Varchar(50),
	@AccountNumber Varchar(15)
)
AS
BEGIN
	SET NOCOUNT ON;

    Select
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
		,BankVerificationStatusID
		,BankVerificationStatusID2
	From
		[dbo].[MDPreLoadedBankAccounts]
	WHERE
		((@IDNumber = IDNumber AND @IDNumber != '') OR (@OoSNumber = OoSNumber AND @OoSNumber != ''))
		AND ((AccountNumber = @AccountNumber AND @AccountNumber != '') OR  @AccountNumber = '')
END
GO
