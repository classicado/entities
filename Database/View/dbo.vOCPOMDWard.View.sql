USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDWard]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vOCPOMDWard]
AS
	SELECT [WardID]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[SuburbID]
      ,[WardCode]
  FROM [MDWard]

GO
