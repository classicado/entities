USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDBBBEEStatusLevelOfContributor]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDBBBEEStatusLevelOfContributor
-- =============================================

CREATE VIEW [dbo].[vOCPOMDBBBEEStatusLevelOfContributor]
AS
SELECT [BBBEEStatusLevelOfContributorID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
      ,[From1May2015Max]
      ,[From1May2015Min]
      ,[Prior1May2015Max]
      ,[Prior1May2015Min]
      ,[RecognitionPercentages]
      ,[NewMax]
      ,[NewMin]
      ,[OldMax]
      ,[OldMin]
      ,[InterfaceValue]
  FROM [CentralSupplierMaster_Prod].[dbo].[MDBBBEEStatusLevelOfContributor]
GO
