USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDSupplierSubType]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDSupplierSubClassification
-- =============================================

CREATE VIEW [dbo].[vOCPOMDSupplierSubType]
AS
	SELECT [SupplierSubClassificationID] MDSupplierSubType
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[AllowInternationalCell]
      ,[AllowInternationalID]
      ,[EventCode]
  FROM [CentralSupplierMaster_Prod].[dbo].[MDSupplierSubClassification]

GO
