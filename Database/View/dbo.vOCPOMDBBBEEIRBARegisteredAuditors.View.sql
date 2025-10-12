USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDBBBEEIRBARegisteredAuditors]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDBBBEEIRBARegisteredAuditors
-- =============================================

CREATE VIEW [dbo].[vOCPOMDBBBEEIRBARegisteredAuditors]
AS
	SELECT [IRBARegisteredAuditorID]
      ,[AuditFirm]
      ,[AuditorName]
      ,[IRBANumber]
      ,[PracticeNumber]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
  FROM [CentralSupplierMaster_Prod].[dbo].[MDBBBEEIRBARegisteredAuditors]

GO
