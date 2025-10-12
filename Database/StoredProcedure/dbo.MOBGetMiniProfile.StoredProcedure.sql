USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGetMiniProfile]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 20 March 2017
-- Description:	Retrieves the details for the mobile version of the supplier Mini Profile
-- =============================================
CREATE PROCEDURE [dbo].[MOBGetMiniProfile]
	
	@MasterSupplierIdentificationID INT
AS
BEGIN
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
-- get the msi and msd statuses
DECLARE @GREEN VARCHAR(10) = 'GREEN'
DECLARE @RED VARCHAR(10) = 'RED'
DECLARE @AMBER VARCHAR(10) = 'AMBER'
DECLARE @NONE VARCHAR(10) = 'NONE'
SELECT 
	DISTINCT
	MSI.MasterSupplierIdentificationID
	,MSI.SupplierNumber
	,MSD.LegalName
	,MSD.TradingName
	,IIF(MSI.IsActive IS NULL,@NONE,
		CASE 
			WHEN MSI.IsActive = 1 THEN @GREEN
			WHEN MSI.IsActive = 0 THEN @RED 
			ELSE @AMBER END 
		) [SupplierActive]
	,MSI.SupplierInactiveDate
	,MSI.SupplierInactiveReason
	,IIF(MSI.SupplierStateID IS NULL,@NONE,
		CASE 
			WHEN MSI.SupplierStateID = 1 THEN @GREEN
			WHEN MSI.SupplierStateID = 2 THEN @RED 
			ELSE @AMBER END 
		) [SupplierState]
	,IIF(MSD.BusinessStatusID IS NULL,@NONE,
		CASE WHEN MSD.BusinessStatusID = 4 THEN @GREEN ELSE @RED END 
		) [BusinessStatus]
	,IIF(FLAGS.Value IS NULL,@NONE,
		CASE 
			WHEN FLAGS.Value = 1 THEN @RED 
			WHEN FLAGS.Value = 0 THEN @GREEN 
			ELSE @AMBER END 
			) [SIFlagStatus]
	INTO #T1
	FROM MasterSupplierIdentification MSI
	LEFT JOIN MasterSupplierDetail MSD on MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
	OUTER APPLY
				( 
					SELECT TOP 1 MSF.MasterSupplierFlagID, MSF.Value FROM 
					MasterSupplierFlag MSF 
					WHERE MSF.MasterSubsetID=MSI.MasterSupplierIdentificationID AND MSF.SubsetID=1
					ORDER BY MSF.Value DESC
				)FLAGS
	WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID

--get tax stati
SELECT
LT.MasterSupplierID
,IIF(MTS.ValidationResponse IS NULL,@NONE,
	CASE 
		WHEN MTS.ValidationResponse = 'Compliant tax status Verified' THEN @GREEN 
		WHEN MTS.ValidationResponse = 'Tax Clearance Compliance Status / Certificate Verified' THEN @GREEN 
		WHEN MTS.ValidationResponse = 'No valid tax clearance certificate' THEN @RED 
		WHEN MTS.ValidationResponse = 'Non-compliant tax status challenged' THEN @RED 
		WHEN MTS.ValidationResponse = 'Non-compliant tax status found' THEN @RED
		ELSE @AMBER
		END 
		) [IncomeTaxStatus]
,IIF(MTS1.ValidationResponse IS NULL,@NONE,
	CASE 
		WHEN MTS1.ValidationResponse = 'Compliant tax status Verified' THEN @GREEN 
		WHEN MTS1.ValidationResponse = 'Tax Clearance Compliance Status / Certificate Verified' THEN @GREEN 
		WHEN MTS1.ValidationResponse = 'No valid tax clearance certificate' THEN @RED 
		WHEN MTS1.ValidationResponse = 'Non-compliant tax status challenged' THEN @RED 
		WHEN MTS1.ValidationResponse = 'Non-compliant tax status found' THEN @RED
		ELSE @AMBER
		END 
		) [VATTaxStatus]
,IIF(MTS2.ValidationResponse IS NULL,@NONE,
	CASE 
		WHEN MTS2.ValidationResponse = 'Compliant tax status Verified' THEN @GREEN 
		WHEN MTS2.ValidationResponse = 'Tax Clearance Compliance Status / Certificate Verified' THEN @GREEN 
		WHEN MTS2.ValidationResponse = 'No valid tax clearance certificate' THEN @RED 
		WHEN MTS2.ValidationResponse = 'Non-compliant tax status challenged' THEN @RED 
		WHEN MTS2.ValidationResponse = 'Non-compliant tax status found' THEN @RED
		ELSE @AMBER
		END 
		) [PAYETaxStatus]
	INTO #T2
FROM LinkMasterSupplierTax LT 
LEFT JOIN MasterTax MT ON LT.MasterTaxID=MT.MasterTaxID
LEFT JOIN MasterTaxStatus MTS ON MTS.MasterTaxStatusID=MT.IncomeTaxStatusID
LEFT JOIN MasterTaxStatus MTS1 ON MTS1.MasterTaxStatusID=MT.VATStatusID
LEFT JOIN MasterTaxStatus MTS2 ON MTS2.MasterTaxStatusID=MT.PAYEStatusID
WHERE LT.MasterSupplierID = @MasterSupplierIdentificationID

-- get the director status
SELECT 
	DISTINCT
	MSI.MasterSupplierIdentificationID
	,CASE 
		WHEN DIR.Value = 1 THEN @RED 
		WHEN DIR.Value = 0 THEN @GREEN 
		ELSE @AMBER END [DirectorFlagStatus]
	INTO #T3
	FROM MasterSupplierIdentification MSI
	LEFT JOIN MasterSupplierDetail MSD on MSD.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
	OUTER APPLY
		(
			SELECT TOP 1 FLAGS.Value FROM 
			LinkMasterSupplierOwnership LO
			LEFT JOIN MasterOwnership MO ON MO.MasterOwnershipID=LO.MasterOwnershipID
			LEFT JOIN MDDirectorStatus MDDS ON MDDS.DirectorStatusID=MO.DirectorStatusID
			OUTER APPLY
				( 
					SELECT TOP 1 MSF.MasterSupplierFlagID, MSF.Value FROM 
					MasterSupplierFlag MSF 
					WHERE MSF.MasterSubsetID=MO.MasterOwnershipID AND MSF.SubsetID=6
					ORDER BY MSF.Value DESC
				)FLAGS
			WHERE LO.MasterSupplierID=MSI.MasterSupplierIdentificationID
			ORDER BY FLAGS.Value DESC
		)DIR
	WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID

-- get the preferred bank
SELECT 
	DISTINCT
	MSI.MasterSupplierIdentificationID
	,IIF(MB.BankVerificationStatusID IS NULL,@NONE,
		CASE 
			WHEN MB.BankVerificationStatusID = 4 THEN @GREEN 
			ELSE @RED END
		) [PreferredBankStatus]
	INTO #T4
	FROM MasterSupplierIdentification MSI
	LEFT JOIN LinkMasterBankAccount LB ON LB.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
	LEFT JOIN MasterBankAccount MB ON MB.MasterBankAccountID=LB.MasterBankAccountID
	WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND MB.IsPreferredAccount = 1

-- get the other bank
SELECT 
	DISTINCT
	MSI.MasterSupplierIdentificationID
	,IIF(B.BankVerificationStatusID IS NULL,@NONE,
		CASE 
			WHEN B.BankVerificationStatusID = 4 THEN @GREEN 
			ELSE @RED END
		) [OtherBankStatus]
	INTO #T5
	FROM MasterSupplierIdentification MSI
	OUTER APPLY
		(
			SELECT DISTINCT TOP 1 MB.BankVerificationStatusID FROM LinkMasterBankAccount LB
			LEFT JOIN MasterBankAccount MB ON MB.MasterBankAccountID=LB.MasterBankAccountID
			WHERE 
				LB.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
				AND MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID 
				AND MB.IsPreferredAccount=0
		)B
	WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID

-- get BEE
SELECT 
	DISTINCT
	MSI.MasterSupplierIdentificationID
	,IIF(BEE.CertificateTypeID IS NULL,@NONE,
		CASE 
			WHEN BEE.CertificateTypeID = 4 THEN @NONE 
			ELSE @AMBER END
		) [BEEStatus]
	INTO #T6
	FROM MasterSupplierIdentification MSI
	OUTER APPLY
		(
			SELECT DISTINCT TOP 1 BE.CertificateTypeID FROM LinkMasterSupplierBBBEEDetails LB
			LEFT JOIN MasterBBBEEDetails BE ON BE.MasterBBBEEDetailsID=LB.MasterBBBEEDetailsID
			WHERE 
				LB.MasterSupplierIdentificationID=MSI.MasterSupplierIdentificationID
		)BEE
	WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID

SELECT 
	T1.MasterSupplierIdentificationID
	,T1.SupplierNumber
	,T1.LegalName
	,T1.TradingName
	,T1.SupplierState
	,T1.SupplierActive
	,T1.SupplierInactiveDate
	,T1.SupplierInactiveReason
	,T1.BusinessStatus
	,T1.SIFlagStatus
	,T2.IncomeTaxStatus
	,T2.VATTaxStatus
	,T2.PAYETaxStatus
	,T3.DirectorFlagStatus
	,T4.PreferredBankStatus
	,T5.OtherBankStatus
	,T6.BEEStatus
FROM #T1 T1
LEFT JOIN #T2 T2 ON T1.MasterSupplierIdentificationID=T2.MasterSupplierID
LEFT JOIN #T3 T3 ON T3.MasterSupplierIdentificationID=T1.MasterSupplierIdentificationID
LEFT JOIN #T4 T4 ON T1.MasterSupplierIdentificationID=T4.MasterSupplierIdentificationID
LEFT JOIN #T5 T5 ON T1.MasterSupplierIdentificationID=T5.MasterSupplierIdentificationID
LEFT JOIN #T6 T6 ON T1.MasterSupplierIdentificationID=T6.MasterSupplierIdentificationID

DROP TABLE #T1
DROP TABLE #T2
DROP TABLE #T3
DROP TABLE #T4
DROP TABLE #T5
DROP TABLE #T6
END


GO
