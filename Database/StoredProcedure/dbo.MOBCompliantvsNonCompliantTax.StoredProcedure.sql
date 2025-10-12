USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBCompliantvsNonCompliantTax]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 08/02/2017
-- Description:	Gets the number compliant vs non-compliant tax payers 
-- =============================================
CREATE PROCEDURE [dbo].[MOBCompliantvsNonCompliantTax]
AS
BEGIN
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT
	MDP.ProvinceID, 
	MDP.Name AS 'Province'
	,CASE WHEN MT.IsValidCertificate = 1
		THEN 1
		ELSE 0
	END AS 'Compliant'
	,CASE WHEN MT.IsValidCertificate = 0
		THEN 1
		ELSE 0
	END AS 'NonCompliant'
INTO
	#TaxByProvince
FROM 
	MasterSupplierIdentification MSI
	INNER JOIN MasterSupplierDetail MSD
		ON MSI.MasterSupplierIdentificationID = MSD.MasterSupplierIdentificationID
	INNER JOIN LinkMasterSupplierTax LMST
		ON MSI.MasterSupplierIdentificationID = LMST.MasterSupplierID
	INNER JOIN MasterTax MT
		ON LMST.MasterTaxID = MT.MasterTaxID
	INNER JOIN LinkMasterSupplierAddress LMA
		ON MSI.MasterSupplierIdentificationID = LMA.MasterSupplierID
	INNER JOIN MasterAddress MA
		ON LMA.MasterAddressID = MA.MasterAddressID
	INNER JOIN MDProvince MDP
		ON MA.ProvinceID = MDP.ProvinceID
		
SELECT
	ProvinceID 
	,Province
	,SUM(Compliant) AS Compliant
	,SUM(NonCompliant) AS NonCompliant
FROM
	#TaxByProvince
GROUP BY
	ProvinceId, Province
ORDER BY
	SUM(Compliant) DESC, SUM(NonCompliant) DESC
DROP Table #TaxByProvince
END

GO
