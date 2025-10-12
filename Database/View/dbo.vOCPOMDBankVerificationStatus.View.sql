USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDBankVerificationStatus]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDBankVerificationStatus
-- =============================================

CREATE VIEW [dbo].[vOCPOMDBankVerificationStatus]
AS
SELECT [BankVerificationStatusID]
      ,[Name]
      ,[Description]
      ,[IsActive]
      ,[EffectiveDate]
      ,[EventCode]
      ,[Code]
  FROM [dbo].[MDBankVerificationStatus]
GO
