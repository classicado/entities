USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vStatisticsBankAccountAge]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO





-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2017-03-03
-- Description:	View of bank account age
-- =============================================

CREATE VIEW [dbo].[vStatisticsBankAccountAge]
AS
SELECT       [BankName]
      ,[Count]
      ,[Age]
      ,Cast ([DateTime] as Date) [Date]
FROM
       [dbo].[StatisticsBankAccountAge]


GO
