USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[IsTheAnyDirectorRestricted]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION  [dbo].[IsTheAnyDirectorRestricted]

(@SupplierNumber VARCHAR(50)) --SELECT [dbo].[IsAnyDirectorRestricted]('MAAA0000698')
RETURNS bit
AS

BEGIN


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
			and a.MasterSupplierIdentificationID =  (SELECT TOP 1 MasterSupplierIdentificationID FROM MasterSupplierIdentification WHERE SupplierNumber = @SupplierNumber)
			INNER JOIN MasterOwnership MO ON MO.MasterOwnershipID = lmso.MasterOwnershipID and mo.IsActive = 1
			INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = mo.[DirectorStatusID]
														AND D.[Name] <> 'Removed'		




			DECLARE @MinID INT = 1
			DECLARE @MaxID INT = (SELECT MAX(ID) FROM @DirectorsSI )




			WHILE (@MinID < @MaxID+1)
			BEGIN
			


						DECLARE  @DirectorRestrictionFlag   table (IdentificationNumber VARCHAR(800) NULL,
											RestrictedMasterOwnershipID INT NULL,
											RestrictedSupplierFlagType VARCHAR(800) NULL,
											SupplierFlagDescription VARCHAR(800) NULL,
											RestrictedSupplier VARCHAR(800) NULL,
											RestrictionLastVerificationDate datetime NULL,
											RestrictionReason VARCHAR(800) NULL)


											
						DECLARE  @DirectorDPSAFlag   table (DPSAMasterOwnershipID INT NULL,
								DPSASupplierFlagType VARCHAR(800) NULL,
								SupplierFlagDescription VARCHAR(800) NULL,
								GovernmentEmployee VARCHAR(800) NULL,
								LastVerificationDate datetime NULL,
								Department VARCHAR(800) NULL)
					    --PRINT  @MinID
						DECLARE @MasterOwnershipID INT = (select top 1 MasterOwnershipID from @DirectorsSI where id = @MinID)

					

						INSERT INTO @DirectorRestrictionFlag
						SELECT DISTINCT mdrs.IdentificationNumber, 
								@MasterOwnershipID as RestrictedMasterOwnershipID,
								mdsf.name AS RestrictedSupplierFlagType,
								mdsf.[Description] AS SupplierFlagDescription,
								CASE WHEN msf.Value = 1 THEN 'Yes' 
								WHEN msf.Value = 0 THEN 'No' END AS RestrictedSupplier
								,msf.LastValidationDate AS RestrictionLastVerificationDate
								,CASE WHEN mdrs.Reason IS NULL THEN 'N/A' 
								ELSE mdrs.Reason END AS RestrictionReason
						from MasterSupplierFlag msf
						inner join  MDSubset  mdssf
						on (msf.SubsetID = mdssf.SubsetID
						AND msf.SubsetID = 6)
						INNER JOIN MasterOwnership mo
						on mo.MasterOwnershipID = msf.MasterSubsetID
						AND mo.MasterOwnershipID = (select top 1 MasterOwnershipID from @DirectorsSI where id = @MinID)
						inner join MDSupplierFlag mdsf
						on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
						and mdsf.SupplierFlagID = 2
						LEFT join MDRestrictedSuppliers mdrs
						on mdrs.IdentificationNumber = mo.SAIDNumber
						AND mdrs.RestrictedSupplierID = (SELECT MAX(RestrictedSupplierID) FROM MDRestrictedSuppliers WHERE IdentificationNumber = mdrs.IdentificationNumber)
						


					    INSERT INTO @DirectorDPSAFlag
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
						from MasterSupplierFlag msf
						inner join  MDSubset  mdssf
						on (msf.SubsetID = mdssf.SubsetID
						AND msf.SubsetID = 6)
						INNER JOIN MasterOwnership mo
						on mo.MasterOwnershipID = msf.MasterSubsetID
						AND mo.MasterOwnershipID = (select top 1 MasterOwnershipID from @DirectorsSI where id = @MinID)
						inner join MDSupplierFlag mdsf
						on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
						and mdsf.SupplierFlagID = 1
						LEFT join MasterGovEmployeeDepartment mged
						on mged.MasterSupplierFlagID = msf.MasterSupplierFlagID

						
						DECLARE  @DirectorRestrictionFlag_ INT  = (select count(1) from @DirectorRestrictionFlag)
						DECLARE @DirectorDPSAFlag_  INT = (select count(1) from @DirectorDPSAFlag)
					

						INSERT INTO @TempDirector (MasterOwnershipID,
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
										FROM  @DirectorRestrictionFlag a
								INNER JOIN  @DirectorDPSAFlag b
										ON  b.DPSAMasterOwnershipID = a.RestrictedMasterOwnershipID
				        

				
				
				
				SET @MinID = @MinID+1


				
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
 


			DECLARE @isAnyDirectorRestricted bit = cast(0 as bit);
	
			IF @MORestricted > 0
					BEGIN
						SET  @isAnyDirectorRestricted = Cast(1 as bit)
					END
			ELSE
					BEGIN
						SET  @isAnyDirectorRestricted =  Cast(0 as bit)
					END



		
		    RETURN @MORestricted;



END
GO
