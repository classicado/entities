USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDSupplierFlagType]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDSupplierFlagType
-- =============================================

CREATE VIEW [dbo].[vOCPOMDSupplierFlagType]
AS
SELECT [SupplierFlagID]
      ,[Name]
      ,[Description]
      ,[IsActive]
      ,[EffectiveDate]
  FROM [dbo].[MDSupplierFlag]
GO
