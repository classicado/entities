USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDProvince]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vOCPOMDProvince]
AS
	SELECT [ProvinceID]
      ,[CountryID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[SupportEmail]
  FROM [MDProvince]

GO
