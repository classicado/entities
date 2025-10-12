USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OOSGetOwnershipNonNaturalBySupplierNumberV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JEMAINE SHEZI
-- Create date: 2017-03-31
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [OOSGetOwnershipNonNaturalBySupplierNumberV2] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[OOSGetOwnershipNonNaturalBySupplierNumberV2]
    @MasterSupplierNumber VARCHAR(50)
AS
BEGIN
	SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT
		A.MasterOwnershipNonNaturalID'OwnershipNonNaturalID'
		,A.SupplierNumber
		,A.LegalName
		,A.TradingName
		,A.SharesInterestPercentage'SharesInterestPercentage'
		,A.IsActive
		,A.CreatedDate
		,A.EditDate
	FROM
		MasterOwnershipNonNatural A WITH(NOLOCK)
		INNER JOIN LinkMasterSupplierOwnershipNonNatural E WITH(NOLOCK) ON E.MasterOwnershipNonNaturalID = A.MasterOwnershipNonNaturalID
		INNER JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON MSI.MasterSupplierIdentificationID = E.MasterSupplierIdentificationID
	WHERE
		MSI.[SupplierNumber] = @MasterSupplierNumber;
END

GO
