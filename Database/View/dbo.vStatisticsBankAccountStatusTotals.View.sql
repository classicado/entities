USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vStatisticsBankAccountStatusTotals]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2017-03-03
-- Description:	View of bank account status Rolled Up
-- =============================================

CREATE VIEW [dbo].[vStatisticsBankAccountStatusTotals]
AS
SELECT  
      [VerificationStatus]
      ,SUM([COUNT]) [Total]
      ,CAST([DateTime] AS DATE) [Date]
FROM
       [dbo].[StatisticsBankAccountStatus]
GROUP BY 
		[dbo].[StatisticsBankAccountStatus].[VerificationStatus]
		,CAST ([DateTime] AS DATE)

GO
