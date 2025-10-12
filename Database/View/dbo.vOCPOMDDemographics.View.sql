USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDDemographics]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDDemographics
-- =============================================

CREATE VIEW [dbo].[vOCPOMDDemographics]
AS
SELECT [DemographicsID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[EventCode]
      ,[AgeFrom]
      ,[AgeTo]
  FROM [dbo].[MDDemographics]
GO
