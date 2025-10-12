USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetSiFlagForRFQ]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Phumudzo Mamphaga
-- Description:	RPTGetSiFlag
-- =============================================
CREATE   PROCEDURE [dbo].[RPTGetSiFlagForRFQ]


  @mastersupplieridentification int 

AS
    BEGIN
        SET NOCOUNT ON;

		IF OBJECT_ID('tempdb..#SIRestrictionFlag') IS NOT NULL
			DROP TABLE #SIRestrictionFlag;
		IF OBJECT_ID('tempdb..#SIDPSAFlag') IS NOT NULL
			DROP TABLE #SIDPSAFlag;

DECLARE  @TempDirector   table (    MasterOwnershipID INT NULL,
									RestrictedSupplier VARCHAR(800) NULL,
									RestrictionReason VARCHAR(800) NULL,
									RestrictionLastVerificationDate DATETIME NULL,
									GovernmentEmployee VARCHAR(800) NULL,	
									Department VARCHAR(800) NULL,
									LastVerificationDate DATETIME NULL)

DECLARE  @TempSI   table (MasterSupplierIdentificationID INT NULL,
						RestrictedSupplier VARCHAR(800) NULL,
						RestrictedDirector VARCHAR(800) NULL,
						RestrictionReason VARCHAR(800) NULL,
						RestrictionLastVerificationDate DATETIME NULL,
						GovernmentEmployee VARCHAR(800) NULL,	
						Department VARCHAR(800) NULL,
						LastVerificationDate DATETIME NULL)


SELECT DISTINCT msf.MasterSupplierFlagID,
				msi.MasterSupplierIdentificationID AS RestrictedMasterSupplierIdentificationID,
				mdsf.name AS RestrictedSupplierFlagType,
				mdsf.[Description] AS SupplierFlagDescription,
				CASE WHEN msf.Value = 0 THEN 'No' 
				WHEN msf.Value = 1 THEN 'Yes' 
				END AS RestrictedSupplier
				,CASE WHEN msf.Value = 0 THEN 'No' 
				WHEN msf.Value = 1 THEN 'Yes' 
				END AS RestrictedDirector
				,msf.LastValidationDate AS RestrictionLastVerificationDate, 
				CASE WHEN mdrs.Reason IS NULL THEN 'N/A' 
					 ELSE mdrs.Reason END AS RestrictionReason
		INTO	#SIRestrictionFlag
		FROM	MasterSupplierFlag msf
INNER JOIN	MDSubset  mdssf
		ON msf.SubsetID = mdssf.SubsetID
	   AND msf.SubsetID = 1
INNER JOIN MasterSupplierIdentification msi
		ON msi.MasterSupplierIdentificationID = msf.MasterSubsetID 
	   AND msf.MasterSubsetID = @mastersupplieridentification 
INNER JOIN  MasterSupplierDetail msd
		ON  msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
INNER JOIN  MDSupplierFlag mdsf
		ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID 
       AND mdsf.SupplierFlagID = 2
 LEFT JOIN  MDRestrictedSuppliers mdrs
		ON (mdrs.IdentificationNumber = msd.SACompanyNumber
		OR mdrs.IdentificationNumber = msd.SAIDNumber)


SELECT DISTINCT msf.MasterSupplierFlagID,
				msi.MasterSupplierIdentificationID AS DPSAMasterSupplierIdentificationID,
				mdsf.name AS DPSASupplierFlagType,
				mdsf.[Description] AS SupplierFlagDescription,
				CASE WHEN msf.Value = 1 THEN 'Yes' 
					WHEN msf.Value = 0 THEN 'No' 
					END AS GovernmentEmployee
				,msf.LastValidationDate AS LastVerificationDate,
				CASE WHEN (SELECT  ST1.Department + '; ' AS [text()]
						   FROM MasterGovEmployeeDepartment ST1
						   WHERE ST1.MasterSupplierFlagID = msf.MasterSupplierFlagID
				           ORDER BY ST1.MasterSupplierFlagID
				           FOR XML PATH ('')) = '' THEN 'N/A'
				     ELSE (SELECT  ST1.Department + '; ' AS [text()]
				           FROM MasterGovEmployeeDepartment ST1
				           WHERE ST1.MasterSupplierFlagID = msf.MasterSupplierFlagID
				           ORDER BY ST1.MasterSupplierFlagID
				           FOR XML PATH ('')) END AS Department
		INTO	#SIDPSAFlag
		FROM	MasterSupplierFlag msf
INNER JOIN		MDSubset  mdssf
		ON  msf.SubsetID = mdssf.SubsetID
	   AND msf.SubsetID = 1
INNER JOIN  MasterSupplierIdentification msi
		ON   msi.MasterSupplierIdentificationID = msf.MasterSubsetID 
       AND  msf.MasterSubsetID = @mastersupplieridentification
INNER JOIN  MDSupplierFlag mdsf
		ON   mdsf.SupplierFlagID = msf.SupplierFlagTypeID
	   AND  mdsf.SupplierFlagID = 1
 LEFT JOIN  MasterGovEmployeeDepartment mged
		ON   mged.MasterSupplierFlagID = msf.MasterSupplierFlagID




declare @SIRestrictionFlag INT = (select count(1) from #SIRestrictionFlag)
declare @SIDPSAFlag INT = (select count(1) from #SIDPSAFlag)
declare @SIDPSAFlagNA INT = (select count(1) from MasterSupplierIdentification a inner join mastersupplierdetail b
							on a.MasterSupplierIdentificationID = b.MasterSupplierIdentificationID 
							and  b.SupplierClassificationID in (1,7) 
							and a.MasterSupplierIdentificationID = @mastersupplieridentification)




IF (@SIRestrictionFlag = 0 AND @SIDPSAFlag = 0 )
BEGIN 



		INSERT INTO @TempSI   (MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictionReason,
						RestrictionLastVerificationDate,
						GovernmentEmployee,	
						Department,
						LastVerificationDate)
		SELECT		@mastersupplieridentification ,
					'TBC (To be confirmed by an organ of state)' AS RestrictedSupplier,
					'N/A' AS RestrictionReason,
					NULL AS RestrictionLastVerificationDate,
					case when @SIDPSAFlagNA = 0 then null else 'TBC (To be confirmed by an organ of state)'end  AS GovernmentEmployee,	
					CASE WHEN @SIDPSAFlagNA = 0 THEN NULL ELSE 'N/A' END AS Department,
					NULL AS LastVerificationDate

END
ELSE IF (@SIRestrictionFlag = 1  AND @SIDPSAFlag = 0 )
BEGIN

		INSERT INTO @TempSI   (MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictedDirector,
						RestrictionReason,
						RestrictionLastVerificationDate,
						GovernmentEmployee,	
						Department,
						LastVerificationDate)
		SELECT		a.RestrictedMasterSupplierIdentificationID,
					a.RestrictedSupplier,
					a.RestrictedDirector,
					a.RestrictionReason,
					a.RestrictionLastVerificationDate,
					CASE WHEN @SIDPSAFlagNA = 0 THEN NULL ELSE 'TBC (To be confirmed by an organ of state)' END AS GovernmentEmployee,	
					CASE WHEN @SIDPSAFlagNA = 0 THEN NULL ELSE 'N/A' END AS Department,
					NULL AS LastVerificationDate
			  FROM  #SIRestrictionFlag a

END
ELSE IF (@SIRestrictionFlag = 0 AND @SIDPSAFlag = 1) 
BEGIN


		INSERT INTO @TempSI   (MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictedDirector,
						RestrictionReason,
						RestrictionLastVerificationDate,
						GovernmentEmployee,	
						Department,
						LastVerificationDate)
			SELECT		b.DPSAMasterSupplierIdentificationID,
						'TBC (To be confirmed by an organ of state)' AS RestrictedSupplier,
						'TBC (To be confirmed by an organ of state)' AS RestrictedDirector,
						'N/A' AS RestrictionReason,
						NULL AS RestrictionLastVerificationDate,
						b.GovernmentEmployee,	
						b.Department,
						b.LastVerificationDate
				  FROM  #SIDPSAFlag b

END
ELSE 
BEGIN 

INSERT INTO @TempSI   (MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictedDirector,
						RestrictionReason,
						RestrictionLastVerificationDate,
						GovernmentEmployee,	
						Department,
						LastVerificationDate)
		SELECT		a.RestrictedMasterSupplierIdentificationID,
					a.RestrictedSupplier,
					a.RestrictedDirector,
					a.RestrictionReason,
					a.RestrictionLastVerificationDate,
					b.GovernmentEmployee,	
					b.Department,
					b.LastVerificationDate
			  FROM  #SIRestrictionFlag a
		INNER JOIN  #SIDPSAFlag b
				ON  b.DPSAMasterSupplierIdentificationID = a.RestrictedMasterSupplierIdentificationID
	
END

		Declare @SupplierNumber nvarchar(100) = (SELECT TOP 1 SupplierNumber FROM MasterSupplierIdentification WHERE MasterSupplierIdentificationID = @mastersupplieridentification)

        --DECLARE @GovEmp int = [dbo].IsGovEmployees(@SupplierNumber)

		DECLARE @GovEmp int =  (SELECT count(*)  FROM vSupplierDirectorFlag vGovEmp
								INNER JOIN [MasterOwnership] mo on mo.MasterOwnershipID = vGovEmp.MasterOwnershipID 
								AND  (vGovEmp.SupplierClassificationID = 4 AND vGovEmp.SupplierSubClassificationID = 15)
								AND vGovEmp.SupplierClassificationID NOT IN (6,5)
								WHERE SupplierNumber = @SupplierNumber)


		SELECT TOP 1    MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictedDirector,
						RestrictionReason,
						RestrictionLastVerificationDate,
						(CASE WHEN @GovEmp = 0 THEN 'No' ELSE 'Yes' END)  as GovernmentEmployee,	
						Department,
						LastVerificationDate
		FROM @TempSI


END
GO
