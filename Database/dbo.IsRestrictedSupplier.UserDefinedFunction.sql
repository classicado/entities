USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[IsRestrictedSupplier]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION [dbo].[IsRestrictedSupplier] (@SupplierNumber varchar(50))
RETURNS bit
AS
BEGIN
	  Declare @isRestrictedSupplier bit = cast(0 as bit);

	 	-- Get Supplier Identification ID --
    DECLARE @MasterSupplierId INT;
    SELECT
        @MasterSupplierId = [MasterSupplierIdentificationID]
    FROM
        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
    WHERE
        [SupplierNumber] = @SupplierNumber;

	DECLARE  @TempSI   table (MasterSupplierIdentificationID INT NULL,
						RestrictedSupplier VARCHAR(800) NULL,
						RestrictionReason VARCHAR(800) NULL,
						RestrictionLastVerificationDate DATETIME NULL,
						GovernmentEmployee VARCHAR(800) NULL,	
						Department VARCHAR(800) NULL,
						LastVerificationDate DATETIME NULL)

		DECLARE  @SIRestrictionFlag   table 
						(MasterSupplierFlagID INT NULL,
						RestrictedMasterSupplierIdentificationID int null,
						RestrictedSupplierFlagType varchar(800) null,
						SupplierFlagDescription varchar(800) null,
						RestrictedSupplier VARCHAR(800) NULL,
						RestrictionLastVerificationDate DATETIME NULL,
						RestrictionReason VARCHAR(800) NULL)

INSERT INTO @SIRestrictionFlag
SELECT DISTINCT msf.MasterSupplierFlagID,
				msi.MasterSupplierIdentificationID AS RestrictedMasterSupplierIdentificationID,
				mdsf.name AS RestrictedSupplierFlagType,
				mdsf.[Description] AS SupplierFlagDescription,
				CASE WHEN msf.Value = 0 THEN 'No' 
				WHEN msf.Value = 1 THEN 'Yes' 
				END AS RestrictedSupplier
				,msf.LastValidationDate AS RestrictionLastVerificationDate, 
				CASE WHEN mdrs.Reason IS NULL THEN 'N/A' 
					 ELSE mdrs.Reason END AS RestrictionReason
		--INTO	#SIRestrictionFlag
		FROM	MasterSupplierFlag msf
INNER JOIN	MDSubset  mdssf
		ON msf.SubsetID = mdssf.SubsetID
	   AND msf.SubsetID = 1
INNER JOIN MasterSupplierIdentification msi
		ON msi.MasterSupplierIdentificationID = msf.MasterSubsetID 
	   AND msf.MasterSubsetID = @MasterSupplierId 
INNER JOIN  MasterSupplierDetail msd
		ON  msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
INNER JOIN  MDSupplierFlag mdsf
		ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID 
       AND mdsf.SupplierFlagID = 2
 LEFT JOIN  MDRestrictedSuppliers mdrs
		ON (mdrs.IdentificationNumber = msd.SACompanyNumber
		OR mdrs.IdentificationNumber = msd.SAIDNumber)

		DECLARE  @SIDPSAFlag   table 
						(MasterSupplierFlagID INT NULL,
						DPSAMasterSupplierIdentificationID int null,
						DPSASupplierFlagType varchar(800) null,
						SupplierFlagDescription varchar(800) null,
						GovernmentEmployee VARCHAR(800) NULL,
						LastVerificationDate DATETIME NULL,
						Department VARCHAR(800) NULL)

INSERT INTO @SIDPSAFlag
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
		--INTO	#SIDPSAFlag
		FROM	MasterSupplierFlag msf
INNER JOIN		MDSubset  mdssf
		ON  msf.SubsetID = mdssf.SubsetID
	   AND msf.SubsetID = 1
INNER JOIN  MasterSupplierIdentification msi
		ON   msi.MasterSupplierIdentificationID = msf.MasterSubsetID 
       AND  msf.MasterSubsetID = @MasterSupplierId
INNER JOIN  MDSupplierFlag mdsf
		ON   mdsf.SupplierFlagID = msf.SupplierFlagTypeID
	   AND  mdsf.SupplierFlagID = 1
 LEFT JOIN  MasterGovEmployeeDepartment mged
		ON   mged.MasterSupplierFlagID = msf.MasterSupplierFlagID

declare @SIRestrictionFlagg INT = (select count(1) from @SIRestrictionFlag)
declare @SIDPSAFlagg INT = (select count(1) from @SIDPSAFlag)
declare @SIDPSAFlagNA INT = (select count(1) from MasterSupplierIdentification a inner join mastersupplierdetail b
							on a.MasterSupplierIdentificationID = b.MasterSupplierIdentificationID 
							and  b.SupplierClassificationID in (1,7) 
							and a.MasterSupplierIdentificationID = @MasterSupplierId)


IF (@SIRestrictionFlagg = 0 AND @SIDPSAFlagg = 0 )
BEGIN 
		INSERT INTO @TempSI   (MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictionReason,
						RestrictionLastVerificationDate,
						GovernmentEmployee,	
						Department,
						LastVerificationDate)
		SELECT		@MasterSupplierId ,
					'TBC (To be confirmed by an organ of state)' AS RestrictedSupplier,
					'N/A' AS RestrictionReason,
					NULL AS RestrictionLastVerificationDate,
					case when @SIDPSAFlagNA = 0 then null else 'TBC (To be confirmed by an organ of state)'end  AS GovernmentEmployee,	
					CASE WHEN @SIDPSAFlagNA = 0 THEN NULL ELSE 'N/A' END AS Department,
					NULL AS LastVerificationDate

END
ELSE IF (@SIRestrictionFlagg > 0 AND @SIDPSAFlagg = 0 )
BEGIN

		INSERT INTO @TempSI   (MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictionReason,
						RestrictionLastVerificationDate,
						GovernmentEmployee,	
						Department,
						LastVerificationDate)
		SELECT		a.RestrictedMasterSupplierIdentificationID,
					a.RestrictedSupplier,
					a.RestrictionReason,
					a.RestrictionLastVerificationDate,
					CASE WHEN @SIDPSAFlagNA = 0 THEN NULL ELSE 'TBC (To be confirmed by an organ of state)' END AS GovernmentEmployee,	
					CASE WHEN @SIDPSAFlagNA = 0 THEN NULL ELSE 'N/A' END AS Department,
					NULL AS LastVerificationDate
			  FROM  @SIRestrictionFlag a

END
ELSE IF @SIRestrictionFlagg = 0 AND @SIDPSAFlagg > 0
BEGIN

		INSERT INTO @TempSI   (MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictionReason,
						RestrictionLastVerificationDate,
						GovernmentEmployee,	
						Department,
						LastVerificationDate)
			SELECT		b.DPSAMasterSupplierIdentificationID,
						'TBC (To be confirmed by an organ of state)' AS RestrictedSupplier,
						'N/A' AS RestrictionReason,
						NULL AS RestrictionLastVerificationDate,
						b.GovernmentEmployee,	
						b.Department,
						b.LastVerificationDate
				  FROM  @SIDPSAFlag b

END
ELSE 
BEGIN 

INSERT INTO @TempSI   (MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictionReason,
						RestrictionLastVerificationDate,
						GovernmentEmployee,	
						Department,
						LastVerificationDate)
		SELECT		a.RestrictedMasterSupplierIdentificationID,
					a.RestrictedSupplier,
					a.RestrictionReason,
					a.RestrictionLastVerificationDate,
					b.GovernmentEmployee,	
					b.Department,
					b.LastVerificationDate
			  FROM  @SIRestrictionFlag a
		INNER JOIN  @SIDPSAFlag b
				ON  b.DPSAMasterSupplierIdentificationID = a.RestrictedMasterSupplierIdentificationID
END


	  select top 1 @isRestrictedSupplier = (case when RestrictedSupplier = 'Yes' THEN  cast(1 as bit) ELSE cast(0 as bit) END )
	  from @TempSI

	 RETURN @isRestrictedSupplier
END
GO
