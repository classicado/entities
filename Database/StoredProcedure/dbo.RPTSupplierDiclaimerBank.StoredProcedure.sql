USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierDiclaimerBank]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Commodities Data per supplier
--Usage:		EXEC [dbo].[RPTSupplierDiclaimerBank] 'MAAA0000006', 'CFAC82CD-A949-44F5-8C68-E58E0591BB9A'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierDiclaimerBank]
	@SupplierNumber varchar (11),
	@SupplierRegistrationSecurityNumber varchar(36)
AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Data --

		DECLARE @MasterSupplierIdentificationID INT = (SELECT MasterSupplierIdentificationID 
													   FROM MasterSupplierIdentification
													   WHERE SupplierNumber = @SupplierNumber 
													   AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber)

		DECLARE @AllBankAcc INT =(SELECT  COUNT(1) FROM MasterBankAccount mba
		INNER JOIN LinkMasterBankAccount lmsba
		ON mba.MasterBankAccountID = lmsba.MasterBankAccountID
		AND lmsba.MasterSupplierIdentificationID = @MasterSupplierIdentificationID)

		DECLARE @LinkedBankAcc INT =(SELECT  COUNT(1) FROM MasterBankAccount mba
		INNER JOIN LinkMasterBankAccount lmsba
		ON mba.MasterBankAccountID = lmsba.MasterBankAccountID
		AND lmsba.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
		AND IsIdentifierLinkedAtBank = 1)


		DECLARE @NotLinkedBankAcc INT = (SELECT  COUNT(1) FROM MasterBankAccount mba
		INNER JOIN LinkMasterBankAccount lmsba
		ON mba.MasterBankAccountID = lmsba.MasterBankAccountID
		AND lmsba.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
		AND (IsIdentifierLinkedAtBank = 0
			OR IsIdentifierLinkedAtBank is NULL))

		DECLARE @IsPreferredAccountLinked INT = (SELECT  COUNT(1) FROM MasterBankAccount mba
		INNER JOIN LinkMasterBankAccount lmsba
		ON mba.MasterBankAccountID = lmsba.MasterBankAccountID
		AND lmsba.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
		AND mba.IsPreferredAccount = 1
		AND mba.IsIdentifierLinkedAtBank = 1)

		Declare @DisplayDisclaimer VARCHAR(10) =( SELECT CASE WHEN @AllBankAcc = 0 THEN 'No'
												  WHEN @NotLinkedBankAcc > 0  and  @LinkedBankAcc > 0 THEN 'Yes'
												  WHEN @NotLinkedBankAcc > 0  THEN 'Yes'
												  ELSE 'No' 
												  END )

		SELECT @DisplayDisclaimer  AS ShowDisclaimer, 
			   CASE WHEN @IsPreferredAccountLinked >0 THEN 'No' ELSE 'Yes' END AS RegSummaryDisplayDisclaimer

END
GO
