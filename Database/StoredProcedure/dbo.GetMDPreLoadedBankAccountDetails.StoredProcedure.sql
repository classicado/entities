USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDPreLoadedBankAccountDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDPreLoadedBankAccountDetails]
(
	@PreLoadedBankAccountID Int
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
		PreLoadedBankAccountID = @PreLoadedBankAccountID
END
GO
