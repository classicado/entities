USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDBBBEESectorCharter]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDBBBEESectorCharter
-- =============================================

CREATE VIEW [dbo].[vOCPOMDBBBEESectorCharter]
AS
	SELECT [SectorCharterID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[Repealed]
      ,[RepealedEffectiveDate]
      ,[Revised]
      ,[RevisedEffectiveDate]
      ,[ParentSectorCharterID]
      ,[InterfaceValue]
  FROM [CentralSupplierMaster_Prod].[dbo].[MDBBBEESectorCharter]

GO
