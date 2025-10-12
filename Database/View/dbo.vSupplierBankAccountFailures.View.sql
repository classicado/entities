USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierBankAccountFailures]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO






-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier directors
-- =============================================

CREATE VIEW [dbo].[vSupplierBankAccountFailures]
AS


	select distinct 
		
		msi.SupplierNumber
		,msi.IsActive [SupplierActive]
		,msd.LegalName
		,msd.TradingName
		,msd.SACompanyNumber
		,msd.SAIDNumber
		,msd.SATrustRegistrationNumber
		,msd.NonProfitOrganisationNumber
		,c.Name [Type]
		,sc.Name [SubType]
		,b.MasterBankAccountID
		, STUFF(b.AccountNumber, 1, 5, 'xxxxx') AccountNumber
		,mdb.Name [BankName]
		,b.Title
		,b.Initials
		,b.FirstName
		,b.LastName
		,b.AccountHolder
		,b.IsPreferredAccount
		,b.IsIdentifierLinkedAtBank
		,s1.Name [Status1]
		,s2.Name [Status2]
		--,(select Repeat from #t1 where b.MasterBankAccountID=#t1.MasterBankAccountID) [Repeat]
		,ba.Repeat
		,a.Name
		,a.Surname
		,a.Email
		,a.CellphoneNumber
		,ba.ResponseDate
		,(SELECT 'Response reason: ' + SUBSTRING((
														select distinct 
														'; ' + mdr.Name AS [text()] 
														from MasterBankAccountVerificationResponse re1
														inner join MDBankVerificationResponse mdr on mdr.BankVerificationResponseID=re1.BankVerificationResponseID
														where re1.MasterBankAccountID=b.MasterBankAccountID
																					FOR XML PATH(''))
																					, 3, 8000)) [Reason]
	 from MasterBankAccount b
	inner join LinkMasterBankAccount lb on lb.MasterBankAccountID=b.MasterBankAccountID
	inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=lb.MasterSupplierIdentificationID
	inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
	inner join MasterBankAccountVerificationResponse r on r.MasterBankAccountID=b.MasterBankAccountID
	inner join MDSupplierClassification c on c.SupplierClassificationID=msd.SupplierClassificationID
	inner join MDSupplierSubClassification sc on sc.SupplierSubClassificationID=msd.SupplierSubClassificationID
	inner join MDBankVerificationStatus s1 on s1.BankVerificationStatusID=b.BankVerificationStatusID
	left join MDBanks mdb on mdb.BankID=b.BankID
	left join MDBankVerificationStatus s2 on s2.BankVerificationStatusID=b.BankVerificationStatusID
	inner join 
	(
		select distinct 
		msi.SupplierNumber
		,b.MasterBankAccountID
		,count(distinct r.ResponseDate) [Repeat]
		,max(r.ResponseDate) [ResponseDate]
		--into #t1
		 from MasterBankAccount b
		inner join LinkMasterBankAccount lb on lb.MasterBankAccountID=b.MasterBankAccountID
		inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=lb.MasterSupplierIdentificationID
		inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
		inner join MasterBankAccountVerificationResponse r on r.MasterBankAccountID=b.MasterBankAccountID
		where b.IsActive=1
		and msi.IsActive=1
		--and DATEDIFF(day,b.EditDate,getdate()) between 0 and 30
		--and DATEDIFF(day,r.ResponseDate,getdate()) between 0 and 30
		and b.BankVerificationStatusID<>4
		group by b.MasterBankAccountID,msi.SupplierNumber
		having count(distinct r.ResponseDate)>1
	)ba on ba.SupplierNumber=msi.SupplierNumber

	outer apply
	(
		select top 1 
			cd.Name
			,cd.Surname
			,cd.Email
			,cd.CellphoneNumber
		 From LinkMasterSupplierUser lu
		 inner join ContactDetails cd on cd.UserID=lu.UserID
		where lu.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
		order by lu.RoleID
	)a
	where b.BankVerificationStatusID<>4
		and msi.IsActive=1
	--order by ba.Repeat desc 
GO
