USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vStatisticsBankAccountStatus]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO





-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2017-03-03
-- Description:	View of bank account status
-- =============================================

CREATE VIEW [dbo].[vStatisticsBankAccountStatus]
AS
SELECT   [BankName]
      ,[IsForeignBankAccount]
      ,[VerificationStatus]
      ,[Count]
      ,cast([DateTime] as date) [Date]
FROM
       [dbo].[StatisticsBankAccountStatus]


GO
