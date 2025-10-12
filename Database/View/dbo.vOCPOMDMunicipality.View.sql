USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDMunicipality]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vOCPOMDMunicipality]
AS
	SELECT [MunicipalityID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[DistrictID]
  FROM [MDMunicipality]

GO
