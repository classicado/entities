USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDDirectorStatus]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDDirectorStatus
-- =============================================

CREATE VIEW [dbo].[vOCPOMDDirectorStatus]
AS
SELECT [DirectorStatusID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
  FROM [dbo].[MDDirectorStatus]
GO
