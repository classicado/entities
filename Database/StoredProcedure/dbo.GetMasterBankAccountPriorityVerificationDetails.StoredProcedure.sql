USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBankAccountPriorityVerificationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterBankAccountPriorityVerificationDetails]
(
	@MasterBankAccountPriorityVerificationID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SELECT
		MasterBankAccountPriorityVerificationID,
		MasterBankAccountID
	FROM
		MasterBankAccountPriorityVerification
	WHERE
		MasterBankAccountPriorityVerificationID = @MasterBankAccountPriorityVerificationID
END

GO
