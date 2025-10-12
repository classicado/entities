USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetSiFlag]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[RPTGetSiFlag]

  @mastersupplieridentification int 

AS
    BEGIN
        SET NOCOUNT ON;

			DECLARE @Goverments nvarchar(50)

		

			IF OBJECT_ID('tempdb..#SupplierIdentification') IS NOT NULL
				DROP TABLE #SupplierIdentification;
			IF OBJECT_ID('tempdb..#SupplierIdentificationPvt') IS NOT NULL
			DROP TABLE #SupplierIdentificationPvt;


			IF OBJECT_ID('tempdb..#DirectorRestrictionFlag') IS NOT NULL
					DROP TABLE #DirectorRestrictionFlag;
			IF OBJECT_ID('tempdb..#DirectorDPSAFlag') IS NOT NULL
					DROP TABLE #DirectorDPSAFlag;


			DECLARE  @TempDirector   table (MasterOwnershipID INT NULL,
								RestrictedSupplier VARCHAR(800) NULL,
								RestrictionReason VARCHAR(800) NULL,
								RestrictionLastVerificationDate DATETIME NULL,
								GovernmentEmployee VARCHAR(800) NULL,	
								Department VARCHAR(800) NULL,
								LastVerificationDate DATETIME NULL)

			DECLARE  @DirectorsSI   table (ID INT IDENTITY(1,1),
											MasterSupplierIdentificationID INT NOT NULL,
											MasterOwnershipID INT NOT NULL)


			INSERT INTO @DirectorsSI (MasterSupplierIdentificationID,MasterOwnershipID)
			select a.MasterSupplierIdentificationID,lmso.MasterOwnershipID
			from MasterSupplierIdentification a
			inner join LinkMasterSupplierOwnership lmso on lmso.MasterSupplierID = a.MasterSupplierIdentificationID
			and a.MasterSupplierIdentificationID = @mastersupplieridentification
			INNER JOIN MasterOwnership MO ON MO.MasterOwnershipID = lmso.MasterOwnershipID and mo.IsActive = 1
			INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = mo.[DirectorStatusID]
														AND D.[Name] <> 'Removed'
	


			DECLARE @MinID INT = 1
			DECLARE @MaxID INT = (SELECT MAX(ID) FROM @DirectorsSI )

			WHILE (@MinID < @MaxID+1)
			BEGIN
			 BEGIN
	
					--PRINT  @MinID
						DECLARE @MasterOwnershipID INT = (select MasterOwnershipID from @DirectorsSI where id = @MinID)


						select  distinct mdrs.IdentificationNumber, 
								@MasterOwnershipID as RestrictedMasterOwnershipID,
								mdsf.name AS RestrictedSupplierFlagType,
								mdsf.[Description] AS SupplierFlagDescription,
								CASE WHEN msf.Value = 1 THEN 'Yes' 
								WHEN msf.Value = 0 THEN 'No' END AS RestrictedSupplier
								,msf.LastValidationDate AS RestrictionLastVerificationDate
								,CASE WHEN mdrs.Reason IS NULL THEN 'N/A' 
								ELSE mdrs.Reason END AS RestrictionReason
						INTO	#DirectorRestrictionFlag
						from MasterSupplierFlag msf
						inner join  MDSubset  mdssf
						on (msf.SubsetID = mdssf.SubsetID
						AND msf.SubsetID = 6)
						INNER JOIN MasterOwnership mo
						on mo.MasterOwnershipID = msf.MasterSubsetID
						AND mo.MasterOwnershipID = (select top 1 MasterOwnershipID from @DirectorsSI where id = @MinID )
						inner join MDSupplierFlag mdsf
						on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
						and mdsf.SupplierFlagID = 2
						LEFT join MDRestrictedSuppliers mdrs
						on mdrs.IdentificationNumber = mo.SAIDNumber
						AND mdrs.RestrictedSupplierID = (SELECT MAX(RestrictedSupplierID) FROM MDRestrictedSuppliers WHERE IdentificationNumber = mdrs.IdentificationNumber)	

						select distinct @MasterOwnershipID AS DPSAMasterOwnershipID,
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
						INTO	#DirectorDPSAFlag
						from MasterSupplierFlag msf
						inner join  MDSubset  mdssf
						on (msf.SubsetID = mdssf.SubsetID
						AND msf.SubsetID = 6)
						INNER JOIN MasterOwnership mo
						on mo.MasterOwnershipID = msf.MasterSubsetID
						AND mo.MasterOwnershipID =  (select top 1 MasterOwnershipID from @DirectorsSI where id = @MinID )
						inner join MDSupplierFlag mdsf
						on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
						and mdsf.SupplierFlagID = 1
						LEFT join MasterGovEmployeeDepartment mged
						on mged.MasterSupplierFlagID = msf.MasterSupplierFlagID



				declare @DirectorRestrictionFlag INT = (select count(1) from #DirectorRestrictionFlag)
				declare @DirectorDPSAFlag INT = (select count(1) from #DirectorDPSAFlag)



				IF (@DirectorRestrictionFlag = 0 AND @DirectorDPSAFlag = 0)  
				BEGIN 
				PRINT '@DirectorRestrictionFlag = 0 AND @DirectorDPSAFlag = 0 '
						INSERT INTO @TempDirector  (MasterOwnershipID,
										RestrictedSupplier,
										RestrictionReason,
										RestrictionLastVerificationDate,
										GovernmentEmployee,	
										Department,
										LastVerificationDate)
						SELECT		 @MasterOwnershipID,
									'TBC (To be confirmed by an organ of state)' AS RestrictedSupplier,
									'N/A' AS RestrictionReason,
									NULL AS RestrictionLastVerificationDate,
									'TBC (To be confirmed by an organ of state)' AS GovernmentEmployee,	
									'N/A' AS Department,
									NULL AS LastVerificationDate

				END
				ELSE IF (@DirectorRestrictionFlag = 1 AND @DirectorDPSAFlag = 0 )
				BEGIN
					PRINT '@DirectorRestrictionFlag = 1 AND @DirectorDPSAFlag = 0 '
						INSERT INTO @TempDirector   (MasterOwnershipID,
										RestrictedSupplier,
										RestrictionReason,
										RestrictionLastVerificationDate,
										GovernmentEmployee,	
										Department,
										LastVerificationDate)
						SELECT		@MasterOwnershipID,
									a.RestrictedSupplier,
									a.RestrictionReason,
									a.RestrictionLastVerificationDate,
									'TBC (To be confirmed by an organ of state)' AS GovernmentEmployee,	
									'N/A' AS Department,
									NULL AS LastVerificationDate
							  FROM  #DirectorRestrictionFlag a

				END
				ELSE IF (@DirectorRestrictionFlag = 0 AND @DirectorDPSAFlag = 1)
				BEGIN
					PRINT '@DirectorRestrictionFlag = 0 AND @DirectorDPSAFlag = 1'
						INSERT INTO @TempDirector   (MasterOwnershipID,
										RestrictedSupplier,
										RestrictionReason,
										RestrictionLastVerificationDate,
										GovernmentEmployee,	
										Department,
										LastVerificationDate)
							SELECT		@MasterOwnershipID,
										'TBC (To be confirmed by an organ of state)' AS RestrictedSupplier,
										'N/A' AS RestrictionReason,
										NULL AS RestrictionLastVerificationDate,
										b.GovernmentEmployee,	
										b.Department,
										b.LastVerificationDate
								  FROM  #DirectorDPSAFlag b

					END
				ELSE IF (@DirectorRestrictionFlag = 1 AND @DirectorDPSAFlag = 1)
				 BEGIN
				INSERT INTO @TempDirector   (MasterOwnershipID,
										RestrictedSupplier,
										RestrictionReason,
										RestrictionLastVerificationDate,
										GovernmentEmployee,	
										Department,
										LastVerificationDate)
						SELECT		@MasterOwnershipID,
									a.RestrictedSupplier,
									a.RestrictionReason,
									a.RestrictionLastVerificationDate,
									b.GovernmentEmployee,	
									b.Department,
									b.LastVerificationDate
							  FROM  #DirectorRestrictionFlag a
						INNER JOIN  #DirectorDPSAFlag b
								ON  b.DPSAMasterOwnershipID = a.RestrictedMasterOwnershipID
				END

					SET @MinID = @MinID+1
					--PRINT'PLUS1'
					--PRINT @MinID


						DROP TABLE #DirectorRestrictionFlag;
						DROP TABLE #DirectorDPSAFlag;

			END
			 IF( @MinID > @MaxID+1)
			BREAK
			  ELSE
			 CONTINUE
			   --print 'came here'
			 END 

		
			DECLARE  @MORestricted  INT = (select COUNT(*) from @TempDirector WHERE RestrictedSupplier = 'Yes')

			DECLARE @MORestrictedNot INT = (select COUNT(*) from @TempDirector WHERE RestrictedSupplier = 'No')

			DECLARE @AllDirectors INT =(select COUNT(*) from @TempDirector)
			
	        DECLARE @MOGovEmp INT=  (select COUNT(*) from @TempDirector WHERE GovernmentEmployee = 'Yes')

			DECLARE @MOGovEmpNot INT =  (select COUNT(*) from @TempDirector WHERE GovernmentEmployee = 'No')
 

			SELECT CASE WHEN @MORestricted > 0 THEN 'Yes' 
				WHEN @AllDirectors > 0 AND @AllDirectors = @MORestricted + @MORestrictedNot AND @MORestricted < 1  THEN 'No' 
				ELSE 'TBC' END AS MORestricted,
			CASE WHEN @MOGovEmp > 0 THEN 'Yes' 
				 WHEN @AllDirectors > 0 AND @AllDirectors = @MOGovEmp + @MOGovEmpNot AND @MOGovEmp < 1  THEN 'No' 
				 ELSE 'TBC' END AS MOGovEmp
			INTO #SupplierIdentification


		


			-- Pivot Data --
			SELECT   
				TempPivot.Property,
				TempPivot.Value 
				INTO #SupplierIdentificationPvt
			FROM   
				(SELECT
					 CONVERT(SQL_VARIANT,MORestricted) AS [Is there any director whom is restricted?]
					,CONVERT(SQL_VARIANT,MOGovEmp) AS [Is there any director who is a government employee?]
				FROM #SupplierIdentification) Person
				UNPIVOT (Value For Property In (
					[Is there any director whom is restricted?],
					[Is there any director who is a government employee?]
						)) AS TempPivot;

		-- Create Commont Table expression to format data to fit report --
		WITH CTE AS
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY C ORDER BY R) AS R,
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY R) AS C,
							 R,
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS R,
										  Property,
										  Value
								   FROM
										  #SupplierIdentificationPvt
							 ) AS A
			   ) AS B
		), FINAL AS (
		SELECT 
				0 AS C
				,0 AS R
				,'SUPPLIER DIRECTOR/MEMBERS' AS Col1Property
				,'' AS Ba
				,'' AS Col1Val
				,'' AS Blank
				,'' AS Col2Property
				,'' AS Bi
				,'' AS Col2Val

            UNION
		SELECT      CTE1.C AS C,
					CTE1.R AS R,
					CTE1.Property AS Col1Property,
					NULL AS Ba,
					CTE1.Value AS Col1Val,
					NULL AS Blank,
					CTE2.Property  AS Col2Property,
					NULL AS Bi,
					CTE2.Value  AS Col2Val
		FROM        CTE AS CTE1
		LEFT JOIN   CTE AS CTE2
					ON     CTE2.C = 2
					AND    CTE2.R = CTE1.R
		WHERE       CTE1.C = 1)
				
		SELECT	@Goverments = CAST(Col2Val AS varchar(5))  
		FROM   FINAL

		-- Drop temp Tables --
		IF OBJECT_ID('tempdb..#SupplierIdentification') IS NOT NULL
			DROP TABLE #SupplierIdentification;
		IF OBJECT_ID('tempdb..#SupplierIdentificationPvt') IS NOT NULL
			DROP TABLE #SupplierIdentificationPvt;


		IF OBJECT_ID('tempdb..#SIRestrictionFlag') IS NOT NULL
			DROP TABLE #SIRestrictionFlag;
		IF OBJECT_ID('tempdb..#SIDPSAFlag') IS NOT NULL
			DROP TABLE #SIDPSAFlag;

		

		DECLARE  @TempSI   table (MasterSupplierIdentificationID INT NULL,
								RestrictedSupplier VARCHAR(800) NULL,
								RestrictedDirector VARCHAR(800) NULL,
								RestrictionReason VARCHAR(800) NULL,
								RestrictionLastVerificationDate DATETIME NULL,
								GovernmentEmployee VARCHAR(800) NULL,	
								Department VARCHAR(800) NULL,
								LastVerificationDate DATETIME NULL)

		SELECT DISTINCT TOP 1 msf.MasterSupplierFlagID,
						msi.MasterSupplierIdentificationID AS RestrictedMasterSupplierIdentificationID,
						mdsf.name AS RestrictedSupplierFlagType,
						mdsf.[Description] AS SupplierFlagDescription,
						CASE WHEN msf.Value = 0 THEN 'No' 
						WHEN msf.Value = 1 THEN 'Yes' 
						END AS RestrictedSupplier
						,CASE WHEN @MORestricted = 0 THEN 'No' 
						WHEN @MORestricted > 0 THEN 'Yes' 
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
				ON  msd.MasterSupplierIdentificationID = msf.MasterSubsetID
		INNER JOIN  MDSupplierFlag mdsf
				ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID 
			   AND mdsf.SupplierFlagID = 2
		 LEFT JOIN  MDRestrictedSuppliers mdrs
				ON (mdrs.IdentificationNumber = msd.SACompanyNumber
				OR mdrs.IdentificationNumber = msd.SAIDNumber)		
	     ORDER BY RestrictionLastVerificationDate DESC
	
		SELECT DISTINCT TOP 1 msf.MasterSupplierFlagID,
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
		ORDER BY LastVerificationDate DESC

		declare @SIRestrictionFlag INT = (select count(1) from #SIRestrictionFlag)
		declare @SIDPSAFlag INT = (select count(1) from #SIDPSAFlag)

		declare @SIDPSAFlagNA INT = (select count(1) from MasterSupplierIdentification a inner join mastersupplierdetail b
									on a.MasterSupplierIdentificationID = b.MasterSupplierIdentificationID 
									and  b.SupplierClassificationID in (1,7) 
									and a.MasterSupplierIdentificationID = @mastersupplieridentification)




		Declare @TempGovernmentEmployee AS Nvarchar(500) = ''
		DECLARE @TempGovernmentEmployee_ INT = (SELECT COUNT(*) FROM @TempDirector WHERE GovernmentEmployee = 'Yes')
	    SET  @TempGovernmentEmployee = 'Yes'

		IF @TempGovernmentEmployee_ = 0  
		BEGIN
			SET  @TempGovernmentEmployee_ = (SELECT COUNT(*) FROM @TempDirector WHERE GovernmentEmployee LIKE 'TBC%')


			SET  @TempGovernmentEmployee = 'TBC(To be confirmed by an organ of state)'
		
	    END 

		IF @TempGovernmentEmployee_ = 0  
		BEGIN
			SET  @TempGovernmentEmployee_ = (SELECT COUNT(*) FROM @TempDirector WHERE GovernmentEmployee = 'No')
			SET  @TempGovernmentEmployee = 'No'
	    END 
		

		
		
		IF (@SIRestrictionFlag = 0 AND @SIDPSAFlag = 0 )
				BEGIN 


				

						INSERT INTO @TempSI   (MasterSupplierIdentificationID,
										RestrictedSupplier,
										RestrictedDirector,
										RestrictionReason,
										RestrictionLastVerificationDate,
										GovernmentEmployee,	
										Department,
										LastVerificationDate)
						SELECT		@mastersupplieridentification ,
									'TBC (To be confirmed by an organ of state)' AS RestrictedSupplier,
									'N/A' AS RestrictionReason,
									'TBC (To be confirmed by an organ of state)' AS RestrictedDirector,
									NULL AS RestrictionLastVerificationDate,
									@TempGovernmentEmployee  AS GovernmentEmployee,	
									CASE WHEN @SIDPSAFlagNA = 0 THEN NULL ELSE 'N/A' END AS Department,
									NULL AS LastVerificationDate

				END
		ELSE IF (@SIRestrictionFlag = 1  AND @SIDPSAFlag = 0)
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
									@TempGovernmentEmployee AS GovernmentEmployee,	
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
										@TempGovernmentEmployee as GovernmentEmployee,	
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
									@TempGovernmentEmployee as GovernmentEmployee,	
									b.Department,
									b.LastVerificationDate
							  FROM  #SIRestrictionFlag a
						INNER JOIN  #SIDPSAFlag b
								ON  b.DPSAMasterSupplierIdentificationID = a.RestrictedMasterSupplierIdentificationID


			
	
		END

				Declare @SupplierNumber nvarchar(100) = (SELECT TOP 1 SupplierNumber FROM MasterSupplierIdentification WHERE MasterSupplierIdentificationID = @mastersupplieridentification)

				SELECT   MasterSupplierIdentificationID,
								RestrictedSupplier,
								RestrictedDirector,
								RestrictionReason,
								RestrictionLastVerificationDate,
								GovernmentEmployee,	
								Department,
								LastVerificationDate
				FROM @TempSI


END
GO
