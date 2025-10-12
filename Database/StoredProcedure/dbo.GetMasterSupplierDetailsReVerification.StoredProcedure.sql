USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierDetailsReVerification]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-09-28
-- Description:	Get Master Supplier Re-verividation Details
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierDetailsReVerification]
	 @SupplierNumber VARCHAR(11)
	,@SupplierRegistrationSecurityNumber VARCHAR(36)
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
	FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK)
	WHERE
		[SupplierNumber] = @SupplierNumber
		AND [SupplierRegistrationSecurityNumber] = @SupplierRegistrationSecurityNumber
END

GO
