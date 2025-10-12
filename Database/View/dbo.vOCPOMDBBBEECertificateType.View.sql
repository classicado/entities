USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOMDBBBEECertificateType]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of MDBBBEECertificateType
-- =============================================

CREATE VIEW [dbo].[vOCPOMDBBBEECertificateType]
AS
SELECT [CertificateTypeID]
      ,[Name]
      ,[Code]
      ,[IsActive]
      ,[EffectiveDate]
  FROM [CentralSupplierMaster_Prod].[dbo].[MDBBBEECertificateType]
GO
