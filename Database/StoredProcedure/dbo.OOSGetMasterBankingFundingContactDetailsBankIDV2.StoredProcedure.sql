USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OOSGetMasterBankingFundingContactDetailsBankIDV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JEMAINE SHEZI
-- Create date: 2017-03-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [OOSGetMasterBankingFundingContactDetailsBankIDV2] '1'
-- =============================================
CREATE PROCEDURE [dbo].[OOSGetMasterBankingFundingContactDetailsBankIDV2]
    @MasterBankID INT = 0
AS
    BEGIN
		SET NOCOUNT ON;
			SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
		SELECT
			ISNULL(MC.MasterContactID, 0) AS FundingContactID,
			ISNULL(LMSC.ReceiveFundingPartnerOTP, CAST(0 AS BIT)) AS ReceiveFundingPartnerOTP
		FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
		INNER JOIN dbo.[LinkMasterBankAccount] LMB WITH(NOLOCK) ON LMB.[MasterSupplierIdentificationID] = MSI.[MasterSupplierIdentificationID]
		INNER JOIN dbo.[MasterBankAccount] MB WITH(NOLOCK) ON MB.[MasterBankAccountID] = LMB.[MasterBankAccountID]
		INNER JOIN dbo.[LinkMasterBankAccountContacts] LMSC WITH(NOLOCK) ON LMSC.[MasterBankAccountID] = MB.[MasterBankAccountID] AND MB.[IsSharedFundingAccount] = 1
		INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
		LEFT JOIN  dbo.LinkMasterContactType MCT ON MCT.MasterContactID = MC.MasterContactID
		INNER JOIN dbo.[MDContactType] MDCT WITH(NOLOCK) ON MDCT.[ContactTypeID] = MCT.[ContactTypeID] AND MDCT.EventCode = 'TYPE_FUNDING_PARTNER'
		INNER JOIN dbo.[MDIDType] MDIDT WITH(NOLOCK) ON MDIDT.[IDTypeID] = MC.[IDTypeID]
		INNER JOIN dbo.[MDBankVerificationStatus] E ON E.[BankVerificationStatusID] = MB.[BankVerificationStatusID] AND MB.BankVerificationStatusID = 4
		WHERE  
			MB.[MasterBankAccountID] = @MasterBankID;
	END
GO
