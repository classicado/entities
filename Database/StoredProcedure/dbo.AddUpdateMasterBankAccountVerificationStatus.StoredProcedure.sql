USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterBankAccountVerificationStatus]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterBankAccountVerificationStatus]
(
	@MasterBankAccountID Int,
	@EditUserID Int,
	@EditDate DateTime,
	@BankVerificationStatusID Int,
	@BankVerificationStatusID2 Int = 0,
	@BankVerificationDate DateTime
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	DECLARE @UpdateSIEditDate Bit = 0

	if(@BankVerificationStatusID = 4) --Changing to STATUS_VERIFIED
	BEGIN
		SET @UpdateSIEditDate = 1
	END ELSE
	BEGIN
		-- get current bank account status
		DECLARE @CurrentStatusID int = 0
		SELECT
			@CurrentStatusID = BankVerificationStatusID
		FROM
			MasterBankAccount
		WHERE MasterBankAccountID = @MasterBankAccountID

		if(@CurrentStatusID = 4 )--Changing from STATUS_VERIFIED
		BEGIN
			SET @UpdateSIEditDate = 1
		END
	END

	--Update master bank account
    UPDATE MasterBankAccount
		SET
			EditUserID = @EditUserID,
			EditDate = @EditDate,
			BankVerificationStatusID = @BankVerificationStatusID,
			BankVerificationStatusID2 = @BankVerificationStatusID2,
			BankVerificationDate = @BankVerificationDate
	WHERE
		MasterBankAccountID = @MasterBankAccountID
		
	if(@UpdateSIEditDate = 1)
	BEGIN
	--Update SI edited date
		Update SI
			SET
				SI.EditUserID = @EditUserID,
				SI.EditDate = @EditDate
		FROM
			MasterBankAccount MB
			INNER JOIN LinkMasterBankAccount LMB
			ON LMB.MasterBankAccountID = MB.MasterBankAccountID
			INNER JOIN MasterSupplierIdentification SI
			ON SI.MasterSupplierIdentificationID = LMB.MasterSupplierIdentificationID
		WHERE
			MB.MasterBankAccountID = @MasterBankAccountID
	END else
	BEGIN
		Update SI
			SET
				SI.EditUserID = @EditUserID
		FROM
			MasterBankAccount MB
			INNER JOIN LinkMasterBankAccount LMB
			ON LMB.MasterBankAccountID = MB.MasterBankAccountID
			INNER JOIN MasterSupplierIdentification SI
			ON SI.MasterSupplierIdentificationID = LMB.MasterSupplierIdentificationID
		WHERE
			MB.MasterBankAccountID = @MasterBankAccountID
	END
END

GO
