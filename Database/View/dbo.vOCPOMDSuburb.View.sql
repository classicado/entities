USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDSuburb]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDSuburb
-- =============================================

CREATE VIEW [dbo].[vOCPOMDSuburb]
AS
SELECT [SuburbID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[CityID]
      ,[Rural]
      ,[Township]
  FROM [dbo].[MDSuburb]
GO
