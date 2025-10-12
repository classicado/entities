USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOSupplierIndustryClassification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of supplier industry classification 
-- =============================================

CREATE VIEW [dbo].[vOCPOSupplierIndustryClassification]
AS
	
	SELECT
		msi.MasterSupplierIdentificationID
		,msi.SupplierNumber
		,mdi.Code [IndustryClassificationCode]
		,mi.PercentageRanking
		,CASE WHEN mi.CoreIndustryIndicator= 0 THEN 'false' WHEN  mi.CoreIndustryIndicator= 1 THEN 'true' END AS CoreIndustryIndicator -- v2 2017-01-14

	FROM
		[dbo].MasterIndustryClassification mi WITH (NOLOCK)
	INNER JOIN [dbo].[MDIndustryClassification] mdi   WITH (NOLOCK) ON mdi.IndustryClassificationID=mi.MDIndustryClassificationID
	INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=mi.MasterSupplierIdentificationID

GO
