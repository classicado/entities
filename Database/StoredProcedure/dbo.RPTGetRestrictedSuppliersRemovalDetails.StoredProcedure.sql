USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetRestrictedSuppliersRemovalDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE PROCEDURE [dbo].[RPTGetRestrictedSuppliersRemovalDetails]
(
  @supplierRestrictionId int 
)
AS
BEGIN
	--SET NOCOUNT ON;
IF OBJECT_ID(N'tempdb..#TESTDATA') IS NOT NULL
DROP TABLE #TESTDATA

SELECT

			sr.IdentificationNumber as PersonIDNumber,
            mdrs.IdentificationNumber as DirectorSupplier,
			mdrs.Name as DirectorName,
			'Supplier'as Director,
			sr.IdentificationNumber  as 'IdentificationNumber',
			sr.RemovalEffectiveDate  as RemovalEffectiveDate,
			(SELECT TOP 1 Name FROM MDSupplierRestrictionRemovalReason 
															WHERE MDSupplierRestrictionRemovalReasonID = sr.MDSupplierRestrictionRemovalReasonID) as Name
														
INTO  #TESTDATA
FROM
		SupplierRestriction sr		
		INNER JOIN MDRestrictedSuppliers mdrs on mdrs.IdentificationNumber  = sr.IdentificationNumber
		
WHERE
    sr.SupplierRestrictionID = @supplierRestrictionId


INSERT INTO #TESTDATA
SELECT

			sr.PersonIDNumber,
            mdrs.IdentificationNumber as DirectorSupplier,
			mdrs.Name as DirectorName,
			'Director'as Director,
			sr.PersonIDNumber  as 'IdentificationNumber',
			sr.RemovalEffectiveDate  as RemovalEffectiveDate,
			(SELECT TOP 1 Name FROM MDSupplierRestrictionRemovalReason 
															WHERE MDSupplierRestrictionRemovalReasonID = sr.RemovalReasonID) as Name
														

FROM
		SupplierRestrictionDirector  sr		
		INNER JOIN MDRestrictedSuppliers mdrs on mdrs.IdentificationNumber  = sr.PersonIDNumber
		
WHERE
    sr.SupplierRestrictionID = @supplierRestrictionId

    SELECT * FROM #TESTDATA
END
GO
