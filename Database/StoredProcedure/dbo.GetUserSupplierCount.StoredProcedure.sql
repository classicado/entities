USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserSupplierCount]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--[GetUserSupplierCount] 11694,1,'1998/063946/23'
CREATE PROCEDURE [dbo].[GetUserSupplierCount]
	@UserID INT,
	@IsActiveSupplier BIT,
	@SupplierIDNumber VARCHAR(50)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED

	
-------------------------------------------------------------------------------------------------------------------------------------------------------

				IF OBJECT_ID('tempdb..#SupplierUserCount') IS NOT NULL
				BEGIN
						DROP TABLE #SupplierUserCount;
				END

				--GETS ALL THE SUPPLIERS FOR USER
				SELECT DISTINCT 
					 lms.UserID AS UserID_1
					,lms.MasterSupplierIdentificationID AS MasterSupplierIdentificationID_1
					,SupplierUserLink.UserID_2
					,SupplierUserLink.MasterSupplierIdentificationID_3
				INTO #SupplierUserCount
				FROM LinkMasterSupplierUser lms 
					INNER JOIN MasterSupplierIdentification msi ON lms.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
					INNER JOIN MasterSupplierDetail msd ON lms.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID
					INNER JOIN MDIDType id_type ON msd.IDTypeID = id_type.IDTypeID
					OUTER APPLY (
									--GETS ALL USERS AND MASTERS FOR PARENT USER
									SELECT 
										lms2.UserID AS UserID_2
										,lms2.MasterSupplierIdentificationID AS MasterSupplierIdentificationID_2
										,v.UserID AS UserID_3
										,v.MasterSupplierIdentificationID AS MasterSupplierIdentificationID_3
									FROM 
										[User] u 
										INNER JOIN LinkMasterSupplierUser lms2 ON u.UserID = lms2.UserID
										INNER JOIN MasterSupplierDetail msd2 ON lms2.MasterSupplierIdentificationID = msd2.MasterSupplierIdentificationID
										OUTER APPLY (
														--GETS ALL USERS AND MASTERS FOR PARENT SUPPLIER
														SELECT 
															 lms3.UserID
															,lms3.MasterSupplierIdentificationID
														FROM 
															LinkMasterSupplierUser lms3 
															INNER JOIN MasterSupplierIdentification msi3 ON lms3.MasterSupplierIdentificationID = msi3.MasterSupplierIdentificationID
															INNER JOIN MasterSupplierDetail msd3 ON msi3.MasterSupplierIdentificationID = msd3.MasterSupplierIdentificationID
														WHERE 
															msi3.IsActive = @IsActiveSupplier
															AND lms3.IsActive = 1
															AND lms2.UserID = lms3.UserID  
															AND lms2.MasterSupplierIdentificationID <> lms3.MasterSupplierIdentificationID 
										) v
									WHERE 
										lms2.IsActive = 1
										AND lms2.MasterSupplierIdentificationID = lms.MasterSupplierIdentificationID
										AND lms2.UserID <> lms.UserID
								) SupplierUserLink
				WHERE 
					msi.IsActive  =  @IsActiveSupplier
					AND lms.IsActive = 1
					AND lms.UserID = @UserID 

-------------------------------------------------------------------------------------------------------------------------------------------------------
				  IF OBJECT_ID('tempdb..#LinkedUserSuppliers') IS NOT NULL
				  BEGIN
							DROP TABLE #LinkedUserSuppliers;
				  END

  
				--get the part of the table that contains the UserIDs and SupplierIdentificationIDs linked to the SupplierIDs that are linked to @UserID
				SELECT 
					UserID_2
					, c.MasterSupplierIdentificationID_1
					,MasterSupplierIdentificationID_3
				INTO #LinkedUserSuppliers
				FROM 
					#SupplierUserCount c
				WHERE 
					c.MasterSupplierIdentificationID_3 IS NOT NULL

/*
 *	Get the total count of suppliers linked to the current user (@UserId), 
 *	and the count of suppliers linked to users who are linked to the suppliers that are linked to the current user (@UserId)
*/


	SELECT COUNT(*) AS TotalUserSupplierCount
	FROM
		(
				SELECT 
					DISTINCT CASE WHEN t.Code='001' THEN 
										msd.SAIDNumber
										WHEN t.Code='002' THEN 
									 	msd.ForeignIDNumber
										WHEN t.Code='003' THEN 
									 	msd.ForeignPassportNumber
										WHEN t.Code='004' THEN 
									 	msd.SACompanyNumber
										WHEN  t.Code='005' THEN 
									 	msd.ForeignCompanyRegistrationNumber
										WHEN t.Code='006' THEN 
									 	msd.InternationalSecuritiesIdentificationNumber
										WHEN t.Code='007' THEN 
									 	msd.SATrustRegistrationNumber
										WHEN t.Code='009' THEN 
									 	msd.WorkPermitNumber
										WHEN t.Code='010' THEN 
									 	msd.AccountingOfficerInternalIdentificationNumber
										WHEN t.Code='011' THEN 
									 	msd.NonProfitOrganisationNumber
										ELSE
									 	'None'
										END UserSuppliersID

				FROM #SupplierUserCount s
				INNER JOIN MasterSupplierIdentification msi ON s.MasterSupplierIdentificationID_1 = msi.MasterSupplierIdentificationID
				INNER JOIN MasterSupplierDetail msd ON s.MasterSupplierIdentificationID_1 = msd.MasterSupplierIdentificationID 
				INNER JOIN MDIDType t ON msd.IDTypeID = t.IDTypeID-- and t.IDTypeID = 4
			UNION
				SELECT 
						DISTINCT CASE WHEN t.Code='001' THEN 
										msd.SAIDNumber
										WHEN t.Code='002' THEN 
										msd.ForeignIDNumber
										WHEN t.Code='003' THEN 
										msd.ForeignPassportNumber
										WHEN t.Code='004' THEN 
										msd.SACompanyNumber
										WHEN t.Code='005' THEN 
										msd.ForeignCompanyRegistrationNumber
										WHEN t.Code='006' THEN 
										msd.InternationalSecuritiesIdentificationNumber
										WHEN t.Code='007' THEN 
										msd.SATrustRegistrationNumber
										WHEN t.Code='009' THEN 
										msd.WorkPermitNumber
										WHEN t.Code='010' THEN 
										msd.AccountingOfficerInternalIdentificationNumber
										WHEN t.Code='011' THEN 
										msd.NonProfitOrganisationNumber
										ELSE
										'None'
										END AS UserSuppliersID
				FROM #LinkedUserSuppliers r
				INNER JOIN MasterSupplierIdentification msi ON r.MasterSupplierIdentificationID_3 = msi.MasterSupplierIdentificationID
					INNER JOIN MasterSupplierDetail msd ON r.MasterSupplierIdentificationID_3 = msd.MasterSupplierIdentificationID 
					INNER JOIN MDIDType t ON msd.IDTypeID = t.IDTypeID --and t.IDTypeID = 4
				WHERE  r.MasterSupplierIdentificationID_3 NOT IN (
																	SELECT 
																		f.MasterSupplierIdentificationID_1
																	FROM 
																		#SupplierUserCount f) 
			UNION
				--this part is important in factoring the IDNumber of the supplier that is still in request state
				--to determine that if this request is submitted it will not violate the limit 
				SELECT @SupplierIDNumber

	) AS ResultTable
END

GO
