USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vPMGRecon5340C]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vPMGRecon5340C]
AS

SELECT 
		--v.PK,
		v.[DeptBankID]
      ,v.[DeptSupplierID]
      ,v.[BankAccNo]
      ,v.[SupplierStatus]
      ,v.[IDNo]
      ,v.[Title]
      ,v.[Initials]
      ,v.[FirstName]
      ,v.[LastNameLegalName]
      ,v.[BnkAccStatus]
      ,v.[BankAccType]
      ,v.[BankName]
      ,v.[BankCode]
      ,v.[BranchName]
      ,v.[BranchNo]
      ,v.[SWID]
	  ,s1.Name MasterStatus1
	  ,s2.Name MasterStatus2

  FROM CentralSupplierDBUploads.[dbo].[5340PMGRecon] v
	left join MasterBankAccount mb on mb.MasterBankAccountID=v.DeptBankID
	left join MDBankVerificationStatus s1 on s1.BankVerificationStatusID=mb.BankVerificationStatusID
	left join MDBankVerificationStatus s2 on s2.BankVerificationStatusID=mb.BankVerificationStatusID2
GO
