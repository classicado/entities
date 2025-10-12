USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierIdentificationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MasterSupplierIdentification
-- Update: RORY - Added SupplierNumber so we can get the details if passing in the SupplierNumber.Needed for Associations.
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierIdentificationDetails]
	@MasterSupplierIdentificationID int,
	@SupplierNumber VARCHAR(50) = ''
AS
BEGIN
	SET NOCOUNT ON;

	   SELECT
		  [MasterSupplierIdentificationID]
		  ,[SupplierNumber]
		  ,[SupplierInactiveReason]
		  ,[IsAssociated]
		  ,[IsActive]
		  ,[SupplierInactiveDate]
		  ,[CreateUserID]
		  ,[CreatedDate]
		  ,[EditUserID]
		  ,[EditDate]
		  ,[SupplierRegistrationSecurityNumber]
		  ,[HaveBankAccount]
		  ,[SupplierStateID]
		  ,[TmpExpiryDate]
		  ,[TmpExtendReason]
		  ,[PMGSupplierStatus]
	FROM
        [dbo].[MasterSupplierIdentification] WITH(NOLOCK)
	WHERE
		[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID OR 
		SupplierNumber = @SupplierNumber;
END

GO
