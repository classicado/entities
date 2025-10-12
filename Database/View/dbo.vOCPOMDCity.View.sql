USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDCity]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vOCPOMDCity]
AS
	SELECT [CityID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[MunicipalityID]
  FROM [MDCity]

GO
