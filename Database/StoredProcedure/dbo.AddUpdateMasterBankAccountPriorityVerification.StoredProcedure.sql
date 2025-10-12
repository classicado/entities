USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterBankAccountPriorityVerification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterBankAccountPriorityVerification]
(
	@MasterBankAccountPriorityVerificationID Int,
	@MasterBankAccountID Int,
	@MasterBankAccountPriorityVerificationIDOut Int Output
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    IF NOT EXISTS(SELECT 1 FROM MasterBankAccountPriorityVerification WHERE MasterBankAccountID = @MasterBankAccountID)
	BEGIN
		INSERT INTO MasterBankAccountPriorityVerification (MasterBankAccountID)
		VALUES(@MasterBankAccountID)

		SET @MasterBankAccountPriorityVerificationIDOut = SCOPE_IDENTITY()
	END
END

GO
