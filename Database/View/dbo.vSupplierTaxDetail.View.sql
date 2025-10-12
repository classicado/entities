USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierTaxDetail]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2017-05-15
-- Description:	View of supplier tax
-- =============================================

CREATE VIEW [dbo].[vSupplierTaxDetail]
AS
select msi.MasterSupplierIdentificationID
	,msi.SupplierNumber
	,mt.IsRegistered
	,mt.VATNumber
	,mt.IncomeTaxNumber
	,mt.PAYENumber
	,mt.IsValidCertificate
	,mt.ValidationResponse
	,left(mts.ValidationResponse,80) [Income Tax Response]
	,left(mts1.ValidationResponse,80) [VAT Tax Response]
	,left(mts2.ValidationResponse,80) [PAYE Tax Response]
 from MasterSupplierIdentification msi
inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
inner join LinkMasterSupplierTax lt on lt.MasterSupplierID=msi.MasterSupplierIdentificationID
inner join MasterTax mt on mt.MasterTaxID=lt.MasterTaxID
left join MasterTaxStatus mts on mts.MasterTaxStatusID=mt.IncomeTaxStatusID
left join MasterTaxStatus mts1 on mts1.MasterTaxStatusID=mt.VATStatusID
left join MasterTaxStatus mts2 on mts2.MasterTaxStatusID=mt.PAYEStatusID
group by msi.MasterSupplierIdentificationID
	,msi.SupplierNumber
	,mt.IsRegistered
	,mt.VATNumber
	,mt.IncomeTaxNumber
	,mt.PAYENumber
	,mt.IsValidCertificate
	,mt.ValidationResponse
	,mts.ValidationResponse 
	,mts1.ValidationResponse
	,mts2.ValidationResponse 


GO
