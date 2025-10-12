USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetDirectorsCompanyInvolvement]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	
--exec [RPTGetDirectorsCompanyInvolvement] 176201
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTGetDirectorsCompanyInvolvement]

	@mastersupplierid int 

AS
    BEGIN
		SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

--DROP TEMP TABLE IF IT EXISTS
IF OBJECT_ID('tempdb.dbo.#SUPPLIER', 'U') IS NOT NULL
  DROP TABLE #SUPPLIER; 

--TO STORE RESULTS
CREATE TABLE #SUPPLIER (MasterOwnershipID INT, SupplierNumber VARCHAR(80))

--GET FOREIGNID MATCHES
INSERT INTO #SUPPLIER
SELECT * FROM
(
	--RETURN MASTEROWNERID AND CONCAT SUPPLIERS
	SELECT 
	 mo2.MasterOwnershipID
	,
		( 
			--RETURN CONCATENATED TEXT
			SELECT SupplierNumber + '; ' AS [text()]
			FROM
			(
				--GET ALL OTHER SUPPLIERS WHERE FOR ID NR MATCHES
				SELECT DISTINCT TOP 6 -- ONLY THE TOP FEW AND THEN ADD ... IF MORE
					msi.SupplierNumber
					,msi.MasterSupplierIdentificationID
				FROM MasterSupplierIdentification msi
				INNER JOIN LinkMasterSupplierOwnership lo ON lo.MasterSupplierID=msi.MasterSupplierIdentificationID
				INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID=lo.MasterOwnershipID
				WHERE msi.MasterSupplierIdentificationID<>msi2.MasterSupplierIdentificationID -- EXCLUDE THIS SUPPLIER
				AND 
				(
				mo.ForeignIDNUmber=mo2.ForeignIDNUmber
				)
				ORDER BY msi.MasterSupplierIdentificationID
			)a
			FOR XML PATH('') 
		) AS [Suppliers]
	FROM MasterSupplierIdentification msi2
	INNER JOIN LinkMasterSupplierOwnership lo2 ON lo2.MasterSupplierID=msi2.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo2 ON mo2.MasterOwnershipID=lo2.MasterOwnershipID
	WHERE msi2.MasterSupplierIdentificationID=@mastersupplierid AND mo2.ForeignIDNUmber<>'' -- IF FOREIGNID IS NOT EMPTY
) b
WHERE b.Suppliers IS NOT NULL

--GET SAID MATCHES
INSERT INTO #SUPPLIER
SELECT * FROM
(
	SELECT 
	 mo2.MasterOwnershipID
	,
		( 
			SELECT SupplierNumber + '; ' AS [text()]
			FROM
			(
				SELECT DISTINCT TOP 6
					msi.SupplierNumber
					,msi.MasterSupplierIdentificationID
				FROM MasterSupplierIdentification msi
				INNER JOIN LinkMasterSupplierOwnership lo ON lo.MasterSupplierID=msi.MasterSupplierIdentificationID
				INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID=lo.MasterOwnershipID
				WHERE msi.MasterSupplierIdentificationID<>msi2.MasterSupplierIdentificationID
				AND 
				(
				mo.SAIDNumber=mo2.SAIDNumber
				)
				ORDER BY msi.MasterSupplierIdentificationID
			)a
			FOR XML PATH('') 
		) AS [Suppliers]
	FROM MasterSupplierIdentification msi2
	INNER JOIN LinkMasterSupplierOwnership lo2 ON lo2.MasterSupplierID=msi2.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo2 ON mo2.MasterOwnershipID=lo2.MasterOwnershipID
	WHERE msi2.MasterSupplierIdentificationID=@mastersupplierid AND mo2.SAIDNumber<>''
) b
WHERE b.Suppliers IS NOT NULL

--GET FOREIGNPASSPORT MATCHES
INSERT INTO #SUPPLIER
SELECT * FROM
(
	SELECT 
	 mo2.MasterOwnershipID
	,
		( 
			SELECT SupplierNumber + '; ' AS [text()]
			FROM
			(
				SELECT DISTINCT TOP 6
					msi.SupplierNumber
					,msi.MasterSupplierIdentificationID
				FROM MasterSupplierIdentification msi
				INNER JOIN LinkMasterSupplierOwnership lo ON lo.MasterSupplierID=msi.MasterSupplierIdentificationID
				INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID=lo.MasterOwnershipID
				WHERE msi.MasterSupplierIdentificationID<>msi2.MasterSupplierIdentificationID
				AND 
				(
				mo.ForeignPassportNumber=mo2.ForeignPassportNumber
				)
				ORDER BY msi.MasterSupplierIdentificationID
			)a
			FOR XML PATH('') 
		) AS [Suppliers]
	FROM MasterSupplierIdentification msi2
	INNER JOIN LinkMasterSupplierOwnership lo2 ON lo2.MasterSupplierID=msi2.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo2 ON mo2.MasterOwnershipID=lo2.MasterOwnershipID
	WHERE msi2.MasterSupplierIdentificationID=@mastersupplierid AND mo2.ForeignPassportNumber<>''
) b
WHERE b.Suppliers IS NOT NULL

--GET WORKPERMIT MATCHES
INSERT INTO #SUPPLIER
SELECT * FROM
(
	SELECT 
	 mo2.MasterOwnershipID
	,
		( 
			SELECT SupplierNumber + '; ' AS [text()]
			FROM
			(
				SELECT DISTINCT TOP 6
					msi.SupplierNumber
					,msi.MasterSupplierIdentificationID
				FROM MasterSupplierIdentification msi
				INNER JOIN LinkMasterSupplierOwnership lo ON lo.MasterSupplierID=msi.MasterSupplierIdentificationID
				INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID=lo.MasterOwnershipID
				WHERE msi.MasterSupplierIdentificationID<>msi2.MasterSupplierIdentificationID
				AND 
				(
				mo.WorkPermitNumber=mo2.WorkPermitNumber
				)
				ORDER BY msi.MasterSupplierIdentificationID
			)a
			FOR XML PATH('') 
		) AS [Suppliers]
	FROM MasterSupplierIdentification msi2
	INNER JOIN LinkMasterSupplierOwnership lo2 ON lo2.MasterSupplierID=msi2.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo2 ON mo2.MasterOwnershipID=lo2.MasterOwnershipID
	WHERE msi2.MasterSupplierIdentificationID=@mastersupplierid AND mo2.WorkPermitNumber<>'' AND mo2.WorkPermitNumber<>'0000000'
) b
WHERE b.Suppliers IS NOT NULL

--ADD ... IF MORE THAN 6
SELECT s.MasterOwnershipID
	,IIF(LEN(s.SupplierNumber)>76,LEFT(S.SupplierNumber,76)+'...',s.SupplierNumber) [Suppliers]
FROM #SUPPLIER S


END
GO
