USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vMUNSUPRecon]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vMUNSUPRecon]
AS

select distinct 
	'RS' Scenario
	,b.PreLoadedBankAccountID
	,b.OoSNumber
	,b.IsVerified
	,b.AccountStatus
	,b.ReasonCode
	,b.BankVerificationStatusID [PreloadedSt1]
	--,b.BankVerificationStatusID2 [PreloadedSt2]
	,b.LastNameCompanyName
	,b.AccountNumber	[PreloadedAccountNumber]
	,s.Name
	--,''-''
	,SupplAcc.SupplierNumber
	,SupplAcc.SupplierActive
	,SupplAcc.SupplierState
	,SupplAcc.AccountNumber
	,SupplAcc.AccountHolder
	,SupplAcc.AccountActive
	,SupplAcc.IsPreferredAccount
	,SupplAcc.IsSIImport
	,SupplAcc.BankVerificationStatusID
	,SupplAcc.Status1
	,SupplAcc.BankVerificationStatusID2
	,SupplAcc.Status2
from MDPreLoadedBankAccounts b
inner join MDBankVerificationStatus s on s.BankVerificationStatusID=b.BankVerificationStatusID
--left join MasterSupplierDetail msd on msd.OoSIDNumber=b.OoSNumber
--left join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
outer apply
(
	select 
		msi.SupplierNumber
		,msi.MasterSupplierIdentificationID
		,msi.isActive [SupplierActive]
		,st.Name [SupplierState]
		,mb.AccountNumber
		,mb.AccountHolder
		,mb.IsActive [AccountActive]
		,mb.IsPreferredAccount
		,mb.IsSIImport
		,mb.BankVerificationStatusID
		,s1.Name [Status1]
		,mb.BankVerificationStatusID2
		,s2.Name [Status2]
	from MasterSupplierDetail msd 
	inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
	inner join LinkMasterBankAccount lb on lb.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
	inner join MasterBankAccount mb on mb.MasterBankAccountID=lb.MasterBankAccountID and mb.AccountNumber=b.AccountNumber
	inner join MDBankVerificationStatus s1 on s1.BankVerificationStatusID=mb.BankVerificationStatusID
	left join MDBankVerificationStatus s2 on s2.BankVerificationStatusID=mb.BankVerificationStatusID2
	left join MDSupplierState st on st.SupplierStateID=msi.SupplierStateID
	where mb.AccountNumber=b.AccountNumber
)SupplAcc
where 
	(
		AccountStatus='RS'
		and 
			(
				IsVerified<>0
				or b.BankVerificationStatusID <> 14
				--or b.BankVerificationStatusID2 <> 0
				or ReasonCode = ''''
				--or AccountActive <> 0
				--or IsPreferredAccount <> 0
				--or SupplierActive <> 0
				--or SupplAcc.BankVerificationStatusID <> 0
				or SupplAcc.SupplierNumber is not null
			)
	)

union

select distinct 
	'R' Scenario
	,b.PreLoadedBankAccountID
	,b.OoSNumber
	,b.IsVerified
	,b.AccountStatus
	,b.ReasonCode
	,b.BankVerificationStatusID [PreloadedSt1]
	--,b.BankVerificationStatusID2 [PreloadedSt2]
	,b.LastNameCompanyName
	,b.AccountNumber	 [PreloadedAccountNumber]
	,s.Name
	--,''-''
	,SupplAcc.SupplierNumber
	,SupplAcc.SupplierActive
	,SupplAcc.SupplierState
	,SupplAcc.AccountNumber
	,SupplAcc.AccountHolder
	,SupplAcc.AccountActive
	,SupplAcc.IsPreferredAccount
	,SupplAcc.IsSIImport
	,SupplAcc.BankVerificationStatusID
	,SupplAcc.Status1
	,SupplAcc.BankVerificationStatusID2
	,SupplAcc.Status2
from MDPreLoadedBankAccounts b
inner join MDBankVerificationStatus s on s.BankVerificationStatusID=b.BankVerificationStatusID
--left join MasterSupplierDetail msd on msd.OoSIDNumber=b.OoSNumber
--left join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
outer apply
(
	select 
		msi.SupplierNumber
		,msi.MasterSupplierIdentificationID
		,msi.isActive [SupplierActive]
		,st.Name [SupplierState]
		,mb.AccountNumber
		,mb.AccountHolder
		,mb.IsActive [AccountActive]
		,mb.IsPreferredAccount
		,mb.IsSIImport
		,mb.BankVerificationStatusID
		,s1.Name [Status1]
		,mb.BankVerificationStatusID2
		,s2.Name [Status2]
	from MasterSupplierDetail msd 
	inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
	inner join LinkMasterBankAccount lb on lb.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
	inner join MasterBankAccount mb on mb.MasterBankAccountID=lb.MasterBankAccountID and mb.AccountNumber=b.AccountNumber
	inner join MDBankVerificationStatus s1 on s1.BankVerificationStatusID=mb.BankVerificationStatusID
	left join MDBankVerificationStatus s2 on s2.BankVerificationStatusID=mb.BankVerificationStatusID2
	left join MDSupplierState st on st.SupplierStateID=msi.SupplierStateID
	where mb.AccountNumber=b.AccountNumber
)SupplAcc
where 
	(
		AccountStatus='R'
		and 
			(
				IsVerified<>0
				or b.BankVerificationStatusID <> 11
				--or b.BankVerificationStatusID2 <> 0
				or ReasonCode = ''
				--or AccountActive <> 0
				--or IsPreferredAccount <> 0
				--or SupplierActive <> 0
				--or SupplAcc.BankVerificationStatusID <> 0
				or SupplAcc.SupplierNumber is not null
			)
	)

union

select distinct 
	'I' Scenario
	,b.PreLoadedBankAccountID
	,b.OoSNumber
	,b.IsVerified
	,b.AccountStatus
	,b.ReasonCode
	,b.BankVerificationStatusID [PreloadedSt1]
	--,b.BankVerificationStatusID2 [PreloadedSt2]
	,b.LastNameCompanyName
	,b.AccountNumber	[PreloadedAccountNumber]
	,s.Name
	--,''-''
	,SupplAcc.SupplierNumber
	,SupplAcc.SupplierActive
	,SupplAcc.SupplierState
	,SupplAcc.AccountNumber
	,SupplAcc.AccountHolder
	,SupplAcc.AccountActive
	,SupplAcc.IsPreferredAccount
	,SupplAcc.IsSIImport
	,SupplAcc.BankVerificationStatusID
	,SupplAcc.Status1
	,SupplAcc.BankVerificationStatusID2
	,SupplAcc.Status2
from MDPreLoadedBankAccounts b
inner join MDBankVerificationStatus s on s.BankVerificationStatusID=b.BankVerificationStatusID
--left join MasterSupplierDetail msd on msd.OoSIDNumber=b.OoSNumber
--left join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
outer apply
(
	select 
		msi.SupplierNumber
		,msi.MasterSupplierIdentificationID
		,msi.isActive [SupplierActive]
		,st.Name [SupplierState]
		,mb.AccountNumber
		,mb.AccountHolder
		,mb.IsActive [AccountActive]
		,mb.IsPreferredAccount
		,mb.IsSIImport
		,mb.BankVerificationStatusID
		,s1.Name [Status1]
		,mb.BankVerificationStatusID2
		,s2.Name [Status2]
	from MasterSupplierDetail msd 
	inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
	inner join LinkMasterBankAccount lb on lb.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
	inner join MasterBankAccount mb on mb.MasterBankAccountID=lb.MasterBankAccountID and mb.AccountNumber=b.AccountNumber
	inner join MDBankVerificationStatus s1 on s1.BankVerificationStatusID=mb.BankVerificationStatusID
	left join MDBankVerificationStatus s2 on s2.BankVerificationStatusID=mb.BankVerificationStatusID2
	left join MDSupplierState st on st.SupplierStateID=msi.SupplierStateID
	where mb.AccountNumber=b.AccountNumber
)SupplAcc
where 
	(
		AccountStatus='I'
		and 
			(
				IsVerified<>0
				or b.BankVerificationStatusID <> 8
				--or b.BankVerificationStatusID2 <> 0
				or ReasonCode <> ''
				or AccountActive <> 0
				or IsPreferredAccount <> 0
				or SupplierActive <> 0
				or SupplAcc.BankVerificationStatusID <> 0
				--or SupplAcc.SupplierNumber is null
			)
	)

union

select distinct 
	'V' Scenario
	,b.PreLoadedBankAccountID
	,b.OoSNumber
	,b.IsVerified
	,b.AccountStatus
	,b.ReasonCode
	,b.BankVerificationStatusID [PreloadedSt1]
	--,b.BankVerificationStatusID2 [PreloadedSt2]
	,b.LastNameCompanyName
	,b.AccountNumber	[PreloadedAccountNumber]
	,s.Name
	--,''-''
	,SupplAcc.SupplierNumber
	,SupplAcc.SupplierActive
	,SupplAcc.SupplierState
	,SupplAcc.AccountNumber
	,SupplAcc.AccountHolder
	,SupplAcc.AccountActive
	,SupplAcc.IsPreferredAccount
	,SupplAcc.IsSIImport
	,SupplAcc.BankVerificationStatusID
	,SupplAcc.Status1
	,SupplAcc.BankVerificationStatusID2
	,SupplAcc.Status2
from MDPreLoadedBankAccounts b
inner join MDBankVerificationStatus s on s.BankVerificationStatusID=b.BankVerificationStatusID
--left join MasterSupplierDetail msd on msd.OoSIDNumber=b.OoSNumber
--left join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
outer apply
(
	select 
		msi.SupplierNumber
		,msi.MasterSupplierIdentificationID
		,msi.isActive [SupplierActive]
		,st.Name [SupplierState]
		,mb.AccountNumber
		,mb.AccountHolder
		,mb.IsActive [AccountActive]
		,mb.IsPreferredAccount
		,mb.IsSIImport
		,mb.BankVerificationStatusID
		,s1.Name [Status1]
		,mb.BankVerificationStatusID2
		,s2.Name [Status2]
	from MasterSupplierDetail msd 
	inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
	inner join LinkMasterBankAccount lb on lb.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
	inner join MasterBankAccount mb on mb.MasterBankAccountID=lb.MasterBankAccountID and mb.AccountNumber=b.AccountNumber
	inner join MDBankVerificationStatus s1 on s1.BankVerificationStatusID=mb.BankVerificationStatusID
	left join MDBankVerificationStatus s2 on s2.BankVerificationStatusID=mb.BankVerificationStatusID2
	left join MDSupplierState st on st.SupplierStateID=msi.SupplierStateID
	where mb.AccountNumber=b.AccountNumber
)SupplAcc
where 
	(
		AccountStatus='V'
		and 
			(
				IsVerified<>1
				or b.BankVerificationStatusID <> 4
				--or b.BankVerificationStatusID2 <> 0
				or ReasonCode <> ''
				or AccountActive <> 1
				or IsPreferredAccount <> 1
				or SupplierActive <> 1
				or SupplAcc.BankVerificationStatusID <> 4
				or SupplAcc.SupplierNumber is null
			)
		and not
			(
				AccountActive=0
				--and IsPreferredAccount=0
				and SupplierActive=0
				and SupplAcc.BankVerificationStatusID=8
			)
	)


GO
