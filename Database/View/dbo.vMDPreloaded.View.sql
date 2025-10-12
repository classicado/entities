USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vMDPreloaded]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vMDPreloaded]
AS

SELECT [PreLoadedBankAccountID]
      ,[IDNumber]
      ,[OoSNumber]
      ,[OoSType]
      ,[IsVerified]
      ,[Title]
      ,[Initials]
      ,[FirstName]
      ,[LastNameCompanyName]
      ,[BankCode]
      ,[BranchName]
      ,[BranchNumber]
      ,[AccountType]
      ,[AccountNumber]
      ,[AccountStatus]
      ,[ReasonCode]
      ,[CreatedDate]
      ,[EditDate]
      ,[BankVerificationStatusID]
  FROM [dbo].[MDPreLoadedBankAccounts]

 
GO
