USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierDiclaimer]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Commodities Data per supplier
--Usage:		EXEC [dbo].[RPTSupplierDiclaimer] 'MAAA0000224', '8658E7E8-BC67-4234-B8E0-730CFB8A7E0F'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierDiclaimer]
	@SupplierNumber varchar (11),
	@SupplierRegistrationSecurityNumber varchar(36)
AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


-- Get Data --
Declare @DisplayDisclaimer INT = (SELECT  msd.SupplierClassificationID
FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
INNER JOIN MasterSupplierDetail msd  WITH (NOLOCK)
ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
AND msi.SupplierNumber = @SupplierNumber
AND msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber)
	
	
Declare @DisplayDisclaimerSI INT = (SELECT  msd.SupplierSubClassificationID
FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
INNER JOIN MasterSupplierDetail msd  WITH (NOLOCK)
ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
AND msi.SupplierNumber = @SupplierNumber
AND msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber)					

Declare @DisplayDisclaimerTax INT = (SELECT  msd.IDTypeID
FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
INNER JOIN MasterSupplierDetail msd  WITH (NOLOCK)
ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
AND msi.SupplierNumber = @SupplierNumber
AND msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber)

			
Declare @DisplayDisclaimerTaxOtherTypes VARCHAR(10) = (SELECT  CASE WHEN MT.TaxPinNumber IS NULL THEN '0'
																	WHEN MT.TaxPinNumber = '' THEN '0' 
																	ELSE MT.TaxPinNumber END AS TaxPinNumber
									FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
									INNER JOIN LinkMasterSupplierTax LMST on lmst.MasterSupplierID = msi.MasterSupplierIdentificationID
									INNER JOIN MasterTax MT ON MT.MasterTaxID = LMST.MasterTaxID
									AND msi.SupplierNumber = @SupplierNumber
									AND msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber)

SELECT CASE WHEN  @DisplayDisclaimer = 4 THEN 'No' 
			WHEN  @DisplayDisclaimer = 1 AND @DisplayDisclaimertax = 1 THEN 'No'
			WHEN  @DisplayDisclaimer = 1 AND @DisplayDisclaimerSI = 19 and @DisplayDisclaimertax = 1 THEN 'No'	
			ELSE 'Yes' END AS ShowDisclaimer,
		
		CASE WHEN  @DisplayDisclaimertax = 7 THEN 'No'
			 WHEN  @DisplayDisclaimer = 4 THEN 'No'	 
			 WHEN  @DisplayDisclaimer = 1 AND @DisplayDisclaimertax = 1 THEN 'No'	
			 WHEN  @DisplayDisclaimerTaxOtherTypes <> '0'  THEN 'No' ELSE 'Yes' END AS ShowDisclaimerTax,
		
		CASE WHEN  @DisplayDisclaimertax = 7 THEN 'No'
			 WHEN  @DisplayDisclaimer = 4 THEN 'No'	 
			 WHEN  @DisplayDisclaimer = 1 AND @DisplayDisclaimertax = 1 THEN 'No'	
			 WHEN  @DisplayDisclaimerTaxOtherTypes ='0'  THEN 'No' ELSE 'Yes' END AS ShowDisclaimerTaxAmber
			 into #ShowDisclaimer
			
			select ShowDisclaimer,ShowDisclaimerTax,ShowDisclaimerTaxAmber  from #ShowDisclaimer


    END
GO
