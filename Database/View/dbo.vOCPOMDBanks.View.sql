USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDBanks]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDBanks
-- =============================================

CREATE VIEW [dbo].[vOCPOMDBanks]
AS
SELECT [BankID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[DefaultBranchCode]
      ,[RequiredMaxLenth]
      ,[ShortCode]
  FROM [dbo].[MDBanks]
GO
