USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTNotifyOOSGetDirectors]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	 
-- =============================================
-- [RPTSupplierSearchRFQQueryParameters]  
CREATE  PROCEDURE [dbo].[RPTNotifyOOSGetDirectors]

	@SupplierRestrictionID int 

AS
    BEGIN
					SET NOCOUNT ON;


					declare @SupplierNumber nvarchar(20) = (SELECT TOP 1 SupplierNumber FROM SupplierRestriction WHERE SupplierRestrictionID = @SupplierRestrictionID)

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
				and a.SupplierNumber  = @SupplierNumber
				INNER JOIN MasterOwnership MO ON MO.MasterOwnershipID = lmso.MasterOwnershipID and mo.IsActive = 1
				INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = mo.[DirectorStatusID]
															AND D.[Name] <> 'Removed'
	
				--SELECT * FROM @DirectorsSI----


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

 		SELECT
            A.[MasterOwnershipID]
           ,CASE WHEN A.[IDTypeID] = 1 THEN [SAIDNumber]
				WHEN A.[IDTypeID] = 2 THEN [ForeignIDNUmber]
				WHEN A.[IDTypeID] = 3 THEN [ForeignPassportNumber]
			END [IDNumber]
           ,A.[Surname] + ', ' + A.[Name] as Surname       
           ,CASE WHEN [A].[IsActive] = 1 THEN 'Is Active'
                 ELSE 'In Active'
            END [RequestStatus]    
			,ISNULL(A.OwnershipPercentage, 0.00) AS OwnershipPercentage,
			tmx.GovernmentEmployee,
			EthID.[Name] as Ethnic,
			gd.[Name] as Gender,
			(CASE WHEN cou.[Name] = 'South Africa' THEN 'Yes' ELSE 'NO' END) as Country
        FROM [MasterOwnership] A WITH (NOLOCK)
        INNER JOIN [dbo].[LinkMasterSupplierOwnership] B WITH (NOLOCK) ON B.[MasterOwnershipID] = A.[MasterOwnershipID]
        INNER JOIN  @TempDirector tmx ON tmx.MasterOwnershipID = a.MasterOwnershipID
		LEFT JOIN MDEthnicGroup EthID ON EthID.EthnicGroupID = A.EthnicGroupID 
		LEFT JOIN MDGender gd on gd.GenderID = a.GenderID
		INNER JOIN MDCountry cou ON cou.CountryID = a.CountryID 
		INNER JOIN SupplierRestrictionDirector RD ON RD.MasterOwnerShipID = A.MasterOwnershipID
		AND RD.SupplierRestrictionID = @SupplierRestrictionID

END
GO
