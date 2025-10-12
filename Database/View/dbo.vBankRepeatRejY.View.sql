USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vBankRepeatRejY]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier bank accounts
-- =============================================

CREATE VIEW [dbo].[vBankRepeatRejY]
--with schemabinding
AS

WITH PMGlog 
	(
		UploadDownload
		,SupplierNumber
		,MasterBankID
		,PMGAHN
		,BankAccountStatus
		,ReasonCode
		,MasterEditDate
		,MasterStatus1
		,MasterStatus1ID
		,MasterStatus2
		,MasterStatus2ID
		,Repeats
	)  
AS  
-- Define the CTE query.  
(  
    SELECT 
		p.[UploadDownload]
		,p.[SupplierNumber]
		,p.[MasterBankID]
		,p.[LastNameLegalName] PMGAHN
		,p.[BankAccountStatus]
		,p.[ReasonCode]
		,p.MasterEditDate
		,p.MasterStatus1
		,p.MasterStatus1ID
		,p.MasterStatus2
		,p.MasterStatus2ID
		,count(*) [Repeats]
		--into #t1
	  FROM [vPMGLogTable] p
	  outer apply
	  (
		select top 1 p1.[LastNameLegalName]
		FROM [vPMGLogTable] p1
		where p1.[MasterBankID]=p.[MasterBankID]
			and p1.uploaddownload ='upload'
		order by p1.batchdate desc
	  )PMGUP
	  where 
	   p.uploaddownload ='download'
	   and p.[BankAccountStatus] = 'R'
	   and p.[ReasonCode]='Y'
	   and p.MasterStatus1ID not in (8,4)
	  group by p.[UploadDownload]
		,p.[SupplierNumber]
		,p.[MasterBankID]
		,p.[LastNameLegalName]
		,p.[BankAccountStatus]
		,p.[ReasonCode]
		,p.MasterEditDate
		,p.MasterStatus1
		,p.MasterStatus1ID
		,p.MasterStatus2
		,p.MasterStatus2ID
		having count(*)>1 
)

SELECT  
		t1.UploadDownload
		,t1.SupplierNumber
		,t1.MasterBankID
		,t1.PMGAHN
		,t1.BankAccountStatus
		,t1.ReasonCode
		,t1.MasterEditDate
		,t1.MasterStatus1
		,t1.MasterStatus1ID
		,t1.MasterStatus2
		,t1.MasterStatus2ID
		,t1.Repeats	
		,mb.accountholder
		,iif(mb.accountholder collate Latin1_General_CS_AS <> t1.PMGAHN collate Latin1_General_CS_AS,'Differ','') AHNDiffer
from PMGlog t1
inner join masterbankaccount mb on mb.masterbankaccountid= t1.MasterBankID
--order by 7 desc


GO
