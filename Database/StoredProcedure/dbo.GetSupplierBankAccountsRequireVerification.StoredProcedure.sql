USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierBankAccountsRequireVerification]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/11/02
-- Description:	Gets a list of master supplier bank accounts that require verification, this will return a list that can be used by safetynet
-- Usage:		EXEC [dbo].[GetSupplierBankAccountsRequireVerification] 0
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierBankAccountsRequireVerification]
(
	@IsPriorityUpload Bit
)
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	--===================================================================================================

	if(@IsPriorityUpload = 1)
	BEGIN
		SELECT
			VS.*
		FROM
			vSupplierBankAccountsRequireVerification VS
			INNER JOIN [dbo].[MasterBankAccountPriorityVerification] P
				ON P.MasterBankAccountID = VS.MasterBankID
		ORDER BY 
			SupplierNumber
	END ELSE
	BEGIN
		SELECT * FROM vSupplierBankAccountsRequireVerification ORDER BY SupplierNumber
	END
END
GO
