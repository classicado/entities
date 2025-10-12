USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterIdBySupplierNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date: 07/12/2015
-- Description:	GetMasterId By SupplierNumber, we didnt have anything like this as far as we could tell and required in one of the organ of state services.
-- Usage:		EXEC dbo.[GetMasterIdBySupplierNumber] 'MAAA0000001';
-- =============================================
CREATE PROC [dbo].[GetMasterIdBySupplierNumber]
    @SupplierNumber VARCHAR(50)
AS
BEGIN
	SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

	SELECT
		 [MasterSupplierIdentificationID]
		,[SupplierRegistrationSecurityNumber]
	FROM
		[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
	WHERE
		[SupplierNumber] = @SupplierNumber;
END
GO
