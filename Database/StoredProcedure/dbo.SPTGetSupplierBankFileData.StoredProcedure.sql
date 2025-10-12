USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetSupplierBankFileData]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/* =============================================
Author:			Wickus Odendaal
Create date:	2015-12-14
Description:	Get Suppliers data for support reasons
Usage:			EXEC dbo.[SPTGetSupplierBankFileData] 'MAAA0000145'
================================================*/
CREATE PROCEDURE [dbo].[SPTGetSupplierBankFileData]
    @SupplierNumber VARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	
	SELECT TOP 100
		SB.[LogID]
	   ,SB.[BatchDate]
	   ,SB.[UploadDownload]
	   ,ISNULL(SB.InterfaceFileVersion, 'V1') as InterfaceFileVersion
	   ,CASE WHEN SB.[UploadDownload] = 'UPLOAD' AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'V1'
				THEN V1U.SafetyNetLogBatchV1UploadID
			 WHEN SB.[UploadDownload] = 'DOWNLOAD' AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'v1'
				THEN V1D.SafetyNetLogBatchV1DownloadID
			 WHEN ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2'
				THEN V2B.SafetyNetLogBatchV2BankAccountID
		END [RecordID]
	   ,[FileName]
	   ,CASE WHEN SB.[UploadDownload] = 'UPLOAD' AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'V1'
				THEN V1U.SupplierNumber
			 WHEN SB.[UploadDownload] = 'DOWNLOAD' AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'V1'
				THEN V1D.SupplierNumber
			 WHEN ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2'
				THEN V2S.SupplierNumber
		END [SupplierNumber]
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2S.Title, ''),ISNULL(V1U.Title, '')) AS Title
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2S.Initials, ''),ISNULL(V1U.Initials, '')) AS Initials
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2S.FirstName, ''),ISNULL(V1U.FirstName, '')) AS FirstName
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2S.LastNameLegalName, ''),ISNULL(V1U.LastNameLegalName, '')) AS LastNameLegalName
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2S.IDNumber, ''),ISNULL(V1U.IDCompanyNumber, '')) AS IDCompanyNumber
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2S.SupplierStatus, ''),'') AS SupplierStatus
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2S.ExportBatchNumber, ''),'') AS ExportBatchNumber
	   ,CASE WHEN SB.[UploadDownload] = 'UPLOAD' AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'V1'
				THEN V1U.MasterBankID
			 WHEN SB.[UploadDownload] = 'DOWNLOAD' AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'V1'
				THEN V1D.MasterBankID
			 WHEN ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2'
				THEN V2B.MasterBankID
		END AS MasterBankID
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2B.BranchName, ''),ISNULL(V1U.BranchName, '')) AS BranchName
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2B.BankBranchNumber, ''),ISNULL(V1U.BranchNumber, '')) AS BranchNumber
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2B.BankAccountNumber, ''),ISNULL(V1U.AccountNumber, '')) AS AccountNumber
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2B.Verified, 0),ISNULL(V1D.Verified, 0)) AS Verified
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2B.ReasonCode, ''),ISNULL(V1D.ReasonCode, '')) AS ReasonCode
	   ,IIF(ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2', ISNULL(V2B.BankAccountStatus, ''),'') AS BankAccountStatus
	FROM
		[dbo].[SafetyNetLogBatch] SB
		LEFT JOIN [dbo].[SafetyNetLogBatchV1Upload] V1U ON V1U.LogID = SB.LogID AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'V1'
		LEFT JOIN [dbo].[SafetyNetLogBatchV1Download] V1D ON V1D.LogID = SB.LogID AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'V1'
		LEFT JOIN [dbo].[SafetyNetLogBatchV2Suppliers] V2S ON V2S.LogID = SB.LogID AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2'
		LEFT JOIN [dbo].[SafetyNetLogBatchV2BankAccounts] V2B ON V2B.SafetyNetLogBatchV2SupplierID = V2S.SafetyNetLogBatchV2SupplierID AND ISNULL(SB.InterfaceFileVersion, 'V1') = 'V2'
	WHERE
		V1U.SupplierNumber = @SupplierNumber
		OR V1D.SupplierNumber = @SupplierNumber
		OR V2S.SupplierNumber = @SupplierNumber
	ORDER BY
		[BatchDate];
END
GO
