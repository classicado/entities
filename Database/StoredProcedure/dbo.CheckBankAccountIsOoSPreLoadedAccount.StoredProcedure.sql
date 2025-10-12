USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckBankAccountIsOoSPreLoadedAccount]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Checks if a bank account number is an OoS preloaded account
-- =============================================
CREATE PROCEDURE [dbo].[CheckBankAccountIsOoSPreLoadedAccount] 
(
	@AccountNumber Varchar(15),
	@IsOoSAcc Bit Output
)
AS
BEGIN
	SET NOCOUNT ON;
	SET @IsOoSAcc = 0

    IF ISNUMERIC(@AccountNumber) = 1
	BEGIN 
		IF EXISTS (SELECT 1 FROM MDPreLoadedBankAccounts WHERE CAST(AccountNumber AS bigint) =  CAST(@AccountNumber AS bigint) AND ISNULL(OoSNumber, '') <> '' AND AccountStatus = 'V')
		BEGIN
			SET @IsOoSAcc = 1
		END
	END
	ELSE
	BEGIN
		IF EXISTS (SELECT 1 FROM MDPreLoadedBankAccounts WHERE  AccountNumber  = @AccountNumber AND ISNULL(OoSNumber, '') <> '' AND AccountStatus = 'V')
		BEGIN
			SET @IsOoSAcc = 1
		END
	END
END
GO
