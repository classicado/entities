USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierPMGMUNSUP]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vSupplierPMGMUNSUP]
AS

select 
	pmg.PreLoadedBankAccountID PMGPreLoadedBankAccountID
	,pmg.IDNumber PMGIDNumber
	,pmg.OoSNumber PMGOoSNumber
	,pmg.OoSType PMGOoSType
	,pmg.IsVerified PMGIsVerified
	,pmg.Title PMGTitle
	,pmg.Initials PMGInitials
	,pmg.FirstName PMGFirstName
	,pmg.LastNameCompanyName PMGLastNameCompanyName
	,pmg.BankCode PMGBankCode
	,pmg.BranchName PMGBranchName
	,pmg.BranchNumber PMGBranchNumber
	,pmg.AccountType PMGAccountType
	,pmg.AccountNumber PMGAccountNumber
	,pmg.AccountStatus PMGAccountStatus
	,pmg.ReasonCode PMGReasonCode
	,pmg.CreatedDate PMGCreatedDate
	,pmg.EditDate PMGEditedDate
	,pmg.BankVerificationStatusID PMGBankVerificationStatusID
	,a.*
 from MDPreLoadedBankAccounts pmg
	left join 
	(
		select msd.*
			,msi.SupplierNumber
			,msi.IsActive [SIActive]
			,msi.HaveBankAccount
			,msi.SupplierInactiveDate
			,msi.SupplierInactiveReason
			,msi.SupplierStateID 
			,mb.IsSIImport
			,mb.AccountHolder
			,mb.AccountNumber
			,mb.IsActive [BankAccountActive]
			,mb.MasterBankAccountID
			,mb.IsPreferredAccount
			,bs1.Name [BankAccountStatus1]
			,bs2.Name [BankAccountStatus2]
		from MasterSupplierDetail msd
		left join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
		left join LinkMasterBankAccount lb on lb.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
		left join MasterBankAccount mb on mb.MasterBankAccountID=lb.MasterBankAccountID
		left join MDBankVerificationStatus bs1 on bs1.BankVerificationStatusID=mb.BankVerificationStatusID
		left join MDBankVerificationStatus bs2 on bs2.BankVerificationStatusID=mb.BankVerificationStatusID2
		where msi.IsActive=1 and mb.IsPreferredAccount=1 and mb.IsActive=1 and mb.IsForeignBankAccount=0
	)a on a.OoSIDNumber=pmg.OoSNumber and cast(pmg.AccountNumber as bigint)= cast(a.AccountNumber as bigint)
	--outer apply
	--(
	--	select top 1 mb.*
	--		, bs1.Name [BankAccountStatus1]
	--		, bs2.Name [BankAccountStatus2]
	--	from LinkMasterBankAccount lb
	--	inner join MasterBankAccount mb on mb.MasterBankAccountID=lb.MasterBankAccountID
	--	left join MDBankVerificationStatus bs1 on bs1.BankVerificationStatusID=mb.BankVerificationStatusID
	--	left join MDBankVerificationStatus bs2 on bs2.BankVerificationStatusID=mb.BankVerificationStatusID2
	--	where lb.MasterSupplierIdentificationID=a.MasterSupplierIdentificationID
	--		and mb.IsPreferredAccount=1 and mb.IsActive=1 and mb.IsForeignBankAccount=0
	--		and cast(pmg.AccountNumber as bigint)= cast(mb.AccountNumber as bigint)
	--)b




GO
