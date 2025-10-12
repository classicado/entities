USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierIdentification_X]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Mphoke Mashabela Updated this Proc
-- Create date: 16-11-2023
-- Description:	Stored Proc Updated 
-- =============================================


-- [dbo].[RPTSupplierIdentification] 'MAAA0003163','D2585ADE-8980-4E7C-A0FA-C2DD3EBE9332'
-- [RPTSupplierIdentification] 'MAAA0003163','D2585ADE-8980-4E7C-A0FA-C2DD3EBE9332'
---SELECT * FROM MasterSupplierIdentification where SupplierNumber = 'MAAA0003078'
---SELECT * FROM  where SupplierNumber = 'MAAA0003078'

CREATE PROCEDURE [dbo].[RPTSupplierIdentification_X] 
@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
   BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;


		IF OBJECT_ID('tempdb..#SupplierIdentification') IS NOT NULL
			DROP TABLE #SupplierIdentification;
		IF OBJECT_ID('tempdb..#SupplierIdentificationPvt') IS NOT NULL
			DROP TABLE #SupplierIdentificationPvt;

--testing flag
	DECLARE  @TempSI TABLE (MasterSupplierIdentificationID INT NULL,
						RestrictedSupplier VARCHAR(800) NULL,
						RestrictedDirector VARCHAR(800) NULL,
						RestrictionReason VARCHAR(800) NULL,
						RestrictionLastVerificationDate DATETIME NULL,
						GovernmentEmployee VARCHAR(800) NULL,	
						Department VARCHAR(800) NULL,
						LastVerificationDate DATETIME  NULL)

		INSERT INTO @TempSI (MasterSupplierIdentificationID,
						RestrictedSupplier,
						RestrictedDirector,
						RestrictionReason,
						RestrictionLastVerificationDate,
						GovernmentEmployee,	
						Department,
						LastVerificationDate)
		EXEC [RPTGetSiFlag] @SupplierIdentificationID

-- We need only unique Ids from MDRestrictedSuppliers Table
DECLARE @TempMDRestrictedSuppliers table (IdentificationNumber VARCHAR(50), EffectiveDate DATETIME NULL)
insert into @TempMDRestrictedSuppliers(IdentificationNumber,EffectiveDate)
select distinct IdentificationNumber,max(EffectiveDate) from MDRestrictedSuppliers
group  by IdentificationNumber

  DECLARE @regDate DATETIME =(SELECT TOP 1 CONVERT(DATETIME, B.RegistrationDate,101)  FROM  MASTERSUPPLIERIDENTIFICATION A 
					INNER JOIN MasterSupplierDetail B ON B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
					AND A.MasterSupplierIdentificationID = @SupplierIdentificationID) 

DECLARE @regDate2 VARCHAR(50) = CONVERT(varchar, @regDate,113) 

---end testing flag

		-- Get Data --
		SELECT      distinct msi.[SupplierNumber],
					CASE WHEN msi.[IsActive] = 0 THEN 'No'  
						 WHEN msi.[IsActive] = '' THEN NULL 
						 WHEN msi.[IsActive] =1 THEN 'Yes' END AS [IsActive],
					CASE WHEN msi.[IsAssociated] = 0 
						THEN NULL  WHEN msi.[IsAssociated] = '' THEN NULL ELSE 'Yes' END AS [IsAssociated],
					case when mdsc.[Name]  = '' then null else mdsc.[Name] end AS SupplierClassification,
					case when mdssc.Name = '' then null else  mdssc.Name end  AS [SupplierSubClassification],

					CASE WHEN msdl.[LegalName] = ''
						 THEN NULL ELSE msdl.[LegalName]  END AS [LegalName],
					CASE WHEN msdl.[TradingName] = '' 
						THEN NULL ELSE msdl.[TradingName]  END AS [TradingName],
					mdit.[Name] AS [IDType],
					msdl.[IDTypeID],
					CASE WHEN msdl.[SAIDNumber]= '' 
						THEN NULL ELSE msdl.[SAIDNumber]  END AS [SAIDNumber],
					CASE WHEN msi.[SupplierInactiveReason]= '' 
						THEN NULL ELSE msi.[SupplierInactiveReason]  END AS [SupplierInactiveReason],
					mdc.Name AS [CountryOfOrigin],
					msdl.[CountryOfOriginID],
					mdgt.Name AS GovernmentType,
					msdl.[GovernmentTypeID],
					CASE WHEN msdl.SupplierClassificationID <> 4 THEN NULL ELSE  mdbusi.Name END as BusinessStatus,
					CASE WHEN msi.[SupplierInactiveDate]= '' THEN NULL 
						 WHEN msi.[SupplierInactiveDate]= '1900-01-01 00:00:00.000' THEN NULL 
						 ELSE convert(varchar, msi.[SupplierInactiveDate],113)  END AS [SupplierInactiveDate],
					CASE WHEN msdl.[ForeignIDNumber]= '' 
						THEN NULL ELSE msdl.[ForeignIDNumber]  END AS [ForeignIDNumber],
					CASE WHEN msdl.[ForeignPassportNumber]= '' 
						THEN NULL ELSE msdl.[ForeignPassportNumber]  END AS [ForeignPassportNumber],
					CASE WHEN msdl.[WorkPermitNumber]= '' 
						THEN NULL ELSE msdl.[WorkPermitNumber]  END AS [WorkPermitNumber],
					CASE WHEN msdl.[SACompanyNumber]= '' 
						THEN NULL ELSE msdl.[SACompanyNumber]  END AS [SACompanyNumber],
					CASE WHEN msdl.[ForeignCompanyRegistrationNumber]= '' 
						THEN NULL ELSE msdl.[ForeignCompanyRegistrationNumber]  END AS [ForeignCompanyRegistrationNumber],
					CASE WHEN msdl.[InternationalSecuritiesIdentificationNumber]= '' 
						THEN NULL ELSE msdl.[InternationalSecuritiesIdentificationNumber]  END AS [InternationalSecuritiesIdentificationNumber],
					CASE WHEN msdl.[SATrustRegistrationNumber]= '' 
						THEN NULL ELSE msdl.[SATrustRegistrationNumber]  END AS [SATrustRegistrationNumber],
					CASE WHEN msdl.[AccountingOfficerInternalIdentificationNumber]= '' 
						THEN NULL ELSE msdl.[AccountingOfficerInternalIdentificationNumber]  END AS [AccountingOfficerInternalIdentificationNumber],
					CASE WHEN @regDate2 = '01 Jan 1900 00:00:00:000' THEN NULL  ELSE @regDate2 END AS [RegistrationDate], 
					dctdc.[Email] AS [CreatedUser],
					convert(varchar, msi.CreatedDate,113) AS CreatedDate ,
					dctde.[Email] AS [EditUser],
					convert(varchar, msi.EditDate,113) AS EditDate,
					tsi.RestrictedSupplier,
					tsi.RestrictedDirector,
					(SELECT top 1  convert(varchar(200), isnull(a.Name, ''))  
					 from MDSupplierRestrictionRejectionReason a
					inner join SupplierRestriction b on b.MDSupplierRestrictionRejectionReasonID = a.MDSupplierRestrictionRejectionReasonID
					inner join MasterSupplierIdentification msi on msi.SupplierNumber = b.SupplierNumber
					where tsi.RestrictedSupplier = 'Yes' or tsi.RestrictedDirector = 'Yes'
					AND b.SupplierNumber = msi.[SupplierNumber]
					ORDER BY b.CreatedDate ASC) AS RestrictionReason
					,
					(SELECT top 1  convert(varchar(200), isnull(a.Name, ''))
					 from MDSupplierRestrictionType a
					inner join SupplierRestriction b on b.MDSupplierRestrictionTypeID = a.MDSupplierRestrictionTypeID
					inner join MasterSupplierIdentification msi on msi.SupplierNumber = b.SupplierNumber
					where tsi.RestrictedSupplier = 'Yes'
					AND tsi.RestrictedDirector = 'Yes'
					AND b.SupplierNumber = msi.SupplierNumber
					ORDER BY b.CreatedDate ASC) AS RestrictionType,

					CASE WHEN tsi.RestrictionLastVerificationDate = '1900-01-01 00:00:00.000' THEN NULL
						 ELSE  convert(varchar, tsi.RestrictionLastVerificationDate,113) END AS RestrictionLastVerificationDate,
					tsi.GovernmentEmployee,	
					--CASE WHEN tsi.Department  = 'N/A' THEN NULL WHEN tsi.GovernmentEmployee  = 'No' THEN NULL ELSE tsi.Department END AS Department,
					--CASE WHEN tsi.LastVerificationDate = '1900-01-01 00:00:00.000' THEN NULL
					--	 ELSE convert(varchar, tsi.LastVerificationDate,113) END  AS LastVerificationDate,
					CASE WHEN msdl.[NonProfitOrganisationNumber]= '' THEN NULL ELSE msdl.[NonProfitOrganisationNumber] END AS [NonProfitOrganisationNumber],
					CASE WHEN msi.HaveBankAccount = 0 THEN 'No'  when msi.HaveBankAccount = 1 then 'Yes' END AS HaveBankAccount,
					CASE WHEN msdl.IsListedOnStockExchange = 1 THEN 'Yes' When msdl.IsListedOnStockExchange = 0 THEN 'No' END AS IsListedOnStockExchange,
					CASE WHEN msdl.IsOwnedByNaturalSAPerson = 1 THEN 'Yes' WHEN msdl.IsOwnedByNaturalSAPerson = 0 THEN 'No' END AS IsOwnedByNaturalSAPerson,
					Case when msdl.[TotalAnnualTurnoverID]  = 0 THEN NULL ELSE mdbetat.Name  END AS[TotalAnnualTurnover],
					Case when msdl.[FinancialYearStartDate] = '' THEN NULL ELSE  convert(varchar,msdl.[FinancialYearStartDate],113)  END AS [FinancialYearStartDate]
					--CASE WHEN rs.EffectiveDate = '1900-01-01 00:00:00.000' THEN NULL
					--	 ELSE  convert(varchar, rs.EffectiveDate,113) END AS RestrictionLastUploadDate
		INTO #SupplierIdentification
		FROM       [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
		INNER JOIN dbo.MasterSupplierDetail msdl WITH (NOLOCK)
			ON     msdl.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			AND    msi.MasterSupplierIdentificationID = @SupplierIdentificationID
			AND    msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
		INNER JOIN    [dbo].[MDSupplierClassification] mdsc  WITH (NOLOCK)
		ON      msdl.[SupplierClassificationID] = mdsc.[SupplierClassificationID]
		INNER JOIN    [dbo].[MDIDType] mdit   WITH (NOLOCK)
		ON      msdl.IDTypeID = mdit.IDTypeID
		INNER JOIN    [dbo].[MDSupplierSubClassification] mdssc  WITH (NOLOCK)
		ON      msdl.[SupplierSubClassificationID] = mdssc.[SupplierSubClassificationID]
		INNER JOIN    [dbo].[MDGovernmentType] mdgt  WITH (NOLOCK)
		ON      msdl.[GovernmentTypeID] = mdgt.[GovernmentTypeID]
		INNER JOIN    [dbo].[MDCountry] mdc  WITH (NOLOCK)		ON      msdl.[CountryOfOriginID] = mdc.[CountryID]
		INNER JOIN    [dbo].[ContactDetails] dctdc  WITH (NOLOCK) ON      msi.CreateUserID = dctdc.[UserID]
		INNER JOIN    [dbo].[ContactDetails] dctde  WITH (NOLOCK) ON      msi.[EditUserID] = dctde.[UserID]
		INNER JOIN	 [dbo].[MDBusinessStatus] mdbusi  WITH (NOLOCK)
		ON		mdbusi.BusinessStatusID = (SELECT TOP 1 CASE WHEN BusinessStatusID = 0 THEN 1 ELSE BusinessStatusID END AS BusinessStatusID
											FROM MasterSupplierDetail WITH (NOLOCK) WHERE MasterSupplierIdentificationID = @SupplierIdentificationID )
		LEFT JOIN MDBBBEETotalAnnualTurnover mdbetat  WITH (NOLOCK)
		ON mdbetat.TotalAnnualTurnoverID = msdl.TotalAnnualTurnoverID
		LEFT JOIN @TempSI tsi
		ON		tsi.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			left join @TempMDRestrictedSuppliers rs on rs.IdentificationNumber = (CASE    WHEN msdl.idtypeid = 1	THEN msdl.SAIDNumber
		WHEN msdl.idtypeid =2	THEN msdl.ForeignIDNumber
WHEN msdl.idtypeid =3	THEN msdl.ForeignPassportNumber
WHEN msdl.idtypeid =4	THEN msdl.SACompanyNumber
WHEN msdl.idtypeid =5	THEN msdl.ForeignCompanyRegistrationNumber
WHEN msdl.idtypeid =6	THEN msdl.InternationalSecuritiesIdentificationNumber
WHEN msdl.idtypeid =7	THEN msdl.SATrustRegistrationNumber
WHEN msdl.idtypeid =8	THEN msdl.ForeignTrustRegistrationNumber
WHEN msdl.idtypeid =9	THEN msdl.WorkPermitNumber
WHEN msdl.idtypeid =11	THEN msdl.NonProfitOrganisationNumber
ELSE msdl.SAIDNumber END) 


		if( exists(select top 1 RestrictedSupplier from #SupplierIdentification t where RestrictedSupplier = 'Yes'  or RestrictedDirector='Yes' ) )
		Begin
				SELECT   
					TempPivot.Property,
					TempPivot.Value 
					INTO #SupplierIdentificationPvt
				FROM   
					(SELECT
						 CONVERT(SQL_VARIANT,SupplierNumber) AS [Supplier number]
						,CONVERT(SQL_VARIANT,IsActive) AS [Is supplier active?]
						,CONVERT(SQL_VARIANT,IsAssociated)  AS [Allow associates?]
						,CONVERT(SQL_VARIANT,SupplierInactiveReason) AS [Supplier inactive reason]
						,CONVERT(SQL_VARIANT,SupplierClassification) AS [Supplier type]
						,CONVERT(SQL_VARIANT,SupplierSubClassification) AS [Supplier sub-type] 
						,CONVERT(SQL_VARIANT,LegalName) AS [Legal name]
						,CONVERT(SQL_VARIANT,TradingName) AS [Trading name]
						,CONVERT(SQL_VARIANT,IDType) AS [Identification type]
						,CONVERT(SQL_VARIANT,SAIDNumber) AS [South African identification number]
						,CONVERT(SQL_VARIANT,SupplierInactiveDate) AS [Supplier inactive date]
						,CONVERT(SQL_VARIANT,GovernmentType) AS [Government breakdown]
						,CONVERT(SQL_VARIANT,CountryOfOrigin) AS [Country of origin]
						,CONVERT(SQL_VARIANT,BusinessStatus ) AS [Business status]
						,CONVERT(SQL_VARIANT,ForeignIDNumber) AS 	[Foreign identification number]
						,CONVERT(SQL_VARIANT,ForeignPassportNumber) AS [Foreign passport number]	
						,CONVERT(SQL_VARIANT,WorkPermitNumber) AS [Work permit number]
						,CONVERT(SQL_VARIANT,ForeignCompanyRegistrationNumber) AS [Foreign company registration number]
						,CONVERT(SQL_VARIANT,InternationalSecuritiesIdentificationNumber) AS [International securities identification number] 
						,CONVERT(SQL_VARIANT,SATrustRegistrationNumber) AS [South African trust registration number]	
						,CONVERT(SQL_VARIANT, AccountingOfficerInternalIdentificationNumber) AS [International identification number (of accounting officer)] 
						,CONVERT(SQL_VARIANT,SACompanyNumber) AS [South African company/CC registration number]
						,CONVERT(SQL_VARIANT,RegistrationDate) AS [Registration date]
						,CONVERT(SQL_VARIANT,CreatedUser)  AS [Created by]
						,CONVERT(SQL_VARIANT,CreatedDate) AS [Created date]
						,CONVERT(SQL_VARIANT,EditUser) AS [Edit by]
						,CONVERT(SQL_VARIANT,EditDate) AS [Edit date]
						,CONVERT(SQL_VARIANT,RestrictedSupplier) AS [Restricted Supplier]
						,CONVERT(SQL_VARIANT,RestrictionReason) AS [Restriction Reason]
						,CONVERT(SQL_VARIANT,RestrictionType) AS [Restriction Type]
						,CONVERT(SQL_VARIANT,RestrictedDirector) AS [Restricted Director]
						,CONVERT(SQL_VARIANT,GovernmentEmployee) AS [Government Employee]	
						--,CONVERT(SQL_VARIANT,RestrictionLastUploadDate) AS [Restriction Last Upload Date]
						--,CONVERT(SQL_VARIANT,Department) AS Department
						--,CONVERT(SQL_VARIANT,LastVerificationDate) AS [Government Employee Last Verification Date]
						,CONVERT(SQL_VARIANT,HaveBankAccount) as [Have Bank Account]
						,CONVERT(SQL_VARIANT,[NonProfitOrganisationNumber]) AS [Non Profit Organisation Number]
						,CONVERT(SQL_VARIANT,IsListedOnStockExchange) as [Is supplier listed on stock exchange]
						,CONVERT(SQL_VARIANT,IsOwnedByNaturalSAPerson) AS [Is supplier owned by natural South African person]
						,CONVERT(SQL_VARIANT,[TotalAnnualTurnover]) AS [Total annual turnover]
						,CONVERT(SQL_VARIANT,[FinancialYearStartDate]) AS [Financial year start date]			
					FROM #SupplierIdentification) Person
					UNPIVOT (Value For Property In (
						[Supplier Number],
						[Is Supplier Active?],
						[Allow associates?],
						[Supplier Inactive Reason],
						[Supplier type],
						[Supplier sub-type],
						[Legal Name],
						[Trading Name],
						[Identification Type],
						[South African Identification Number],
						[Supplier Inactive Date],
						[Government Breakdown],
						[Business status],
						[Country of Origin],
						[Foreign Identification Number],
						[Foreign Passport Number],	
						[Work Permit Number],
						[Foreign Company Registration Number],
						[International Securities Identification Number], 
						[South African Trust Registration Number],	
						--[International Identification Number (of accounting officer)], 
						[South African Company/CC Registration Number],
						[Non Profit Organisation Number],
						[Have Bank Account],
						[Total annual turnover],
						[Financial year start date],
						[Registration Date],
						[Created by],
						[Created Date],
						[Edit by],
						[Edit Date],
						[Restricted Supplier],
						[Restriction Reason],
						[Restriction Type],
						[Restricted Director],
						[Government Employee]
						--[Restriction Last Verification Date],			
						--Department,
						--[Government Employee Last Verification Date]
						--,[Restriction Last Upload Date]

						--,[Is supplier listed on stock exchange]
						--,[Is supplier owned by natural South African person]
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
				)
				SELECT      CTE1.Property AS PropertyCola,
							NULL AS Ba,
							CTE1.Value AS ValueCola,
							NULL AS Blank,
							CTE2.Property  AS PropertyColb,
							NULL AS Bi,
							CTE2.Value  AS ValueColb
				FROM        CTE AS CTE1
				LEFT JOIN   CTE AS CTE2
							ON     CTE2.C = 2
							AND    CTE2.R = CTE1.R
				WHERE       CTE1.C = 1
		end




		else
		begin
				SELECT   
					TempPivot.Property,
					TempPivot.Value 
					INTO #SupplierIdentificationPvtB
				FROM   
					(SELECT
						 CONVERT(SQL_VARIANT,SupplierNumber) AS [Supplier number]
						,CONVERT(SQL_VARIANT,IsActive) AS [Is supplier active?]
						,CONVERT(SQL_VARIANT,IsAssociated)  AS [Allow associates?]
						,CONVERT(SQL_VARIANT,SupplierInactiveReason) AS [Supplier inactive reason]
						,CONVERT(SQL_VARIANT,SupplierClassification) AS [Supplier type]
						,CONVERT(SQL_VARIANT,SupplierSubClassification) AS [Supplier sub-type] 
						,CONVERT(SQL_VARIANT,LegalName) AS [Legal name]
						,CONVERT(SQL_VARIANT,TradingName) AS [Trading name]
						,CONVERT(SQL_VARIANT,IDType) AS [Identification type]
						,CONVERT(SQL_VARIANT,SAIDNumber) AS [South African identification number]
						,CONVERT(SQL_VARIANT,SupplierInactiveDate) AS [Supplier inactive date]
						,CONVERT(SQL_VARIANT,GovernmentType) AS [Government breakdown]
						,CONVERT(SQL_VARIANT,CountryOfOrigin) AS [Country of origin]
						,CONVERT(SQL_VARIANT,BusinessStatus ) AS [Business status]
						,CONVERT(SQL_VARIANT,ForeignIDNumber) AS 	[Foreign identification number]
						,CONVERT(SQL_VARIANT,ForeignPassportNumber) AS [Foreign passport number]	
						,CONVERT(SQL_VARIANT,WorkPermitNumber) AS [Work permit number]
						,CONVERT(SQL_VARIANT,ForeignCompanyRegistrationNumber) AS [Foreign company registration number]
						,CONVERT(SQL_VARIANT,InternationalSecuritiesIdentificationNumber) AS [International securities identification number] 
						,CONVERT(SQL_VARIANT,SATrustRegistrationNumber) AS [South African trust registration number]	
						,CONVERT(SQL_VARIANT, AccountingOfficerInternalIdentificationNumber) AS [International identification number (of accounting officer)] 
						,CONVERT(SQL_VARIANT,SACompanyNumber) AS [South African company/CC registration number]
						,CONVERT(SQL_VARIANT,RegistrationDate) AS [Registration date]
						,CONVERT(SQL_VARIANT,CreatedUser)  AS [Created by]
						,CONVERT(SQL_VARIANT,CreatedDate) AS [Created date]
						,CONVERT(SQL_VARIANT,EditUser) AS [Edit by]
						,CONVERT(SQL_VARIANT,EditDate) AS [Edit date]
						,CONVERT(SQL_VARIANT,RestrictedSupplier) AS [Restricted Supplier]
						,CONVERT(SQL_VARIANT,RestrictionReason) AS [Restriction Reason]
						,CONVERT(SQL_VARIANT,RestrictionType) AS [Restriction Type]
						,CONVERT(SQL_VARIANT,RestrictedDirector) AS [Restricted Director]
						,CONVERT(SQL_VARIANT,GovernmentEmployee) AS [Government Employee]	
						--,CONVERT(SQL_VARIANT,RestrictionLastUploadDate) AS [Restriction Last Upload Date]
						--,CONVERT(SQL_VARIANT,Department) AS Department
						--,CONVERT(SQL_VARIANT,LastVerificationDate) AS [Government Employee Last Verification Date]
						,CONVERT(SQL_VARIANT,HaveBankAccount) as [Have Bank Account]
						,CONVERT(SQL_VARIANT,[NonProfitOrganisationNumber]) AS [Non Profit Organisation Number]
						,CONVERT(SQL_VARIANT,IsListedOnStockExchange) as [Is supplier listed on stock exchange]
						,CONVERT(SQL_VARIANT,IsOwnedByNaturalSAPerson) AS [Is supplier owned by natural South African person]
						,CONVERT(SQL_VARIANT,[TotalAnnualTurnover]) AS [Total annual turnover]
						,CONVERT(SQL_VARIANT,[FinancialYearStartDate]) AS [Financial year start date]			
					FROM #SupplierIdentification) Person
					UNPIVOT (Value For Property In (
						[Supplier Number],
						[Is Supplier Active?],
						[Allow associates?],
						[Supplier Inactive Reason],
						[Supplier type],
						[Supplier sub-type],
						[Legal Name],
						[Trading Name],
						[Identification Type],
						[South African Identification Number],
						[Supplier Inactive Date],
						[Government Breakdown],
						[Business status],
						[Country of Origin],
						[Foreign Identification Number],
						[Foreign Passport Number],	
						[Work Permit Number],
						[Foreign Company Registration Number],
						[International Securities Identification Number], 
						[South African Trust Registration Number],	
						--[International Identification Number (of accounting officer)], 
						[South African Company/CC Registration Number],
						[Non Profit Organisation Number],
						[Have Bank Account],
						[Total annual turnover],
						[Financial year start date],
						[Registration Date],
						[Created by],
						[Created Date],
						[Edit by],
						[Edit Date],
						[Restricted Supplier],
						[Restriction Reason],
					    [Restriction Type],
						[Restricted Director],
						[Government Employee]
						--[Restriction Last Verification Date],			
						--Department,
						--[Government Employee Last Verification Date]
						--,[Restriction Last Upload Date]

						--,[Is supplier listed on stock exchange]
						--,[Is supplier owned by natural South African person]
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
												  #SupplierIdentificationPvtB
									 ) AS A
					   ) AS B
				)
				SELECT      CTE1.Property AS PropertyCola,
							NULL AS Ba,
							CTE1.Value AS ValueCola,
							NULL AS Blank,
							CTE2.Property  AS PropertyColb,
							NULL AS Bi,
							CTE2.Value  AS ValueColb
				FROM        CTE AS CTE1
				LEFT JOIN   CTE AS CTE2
							ON     CTE2.C = 2
							AND    CTE2.R = CTE1.R
				WHERE       CTE1.C = 1
		end

		-- Drop temp Tables --
		IF OBJECT_ID('tempdb..#SupplierIdentification') IS NOT NULL
			DROP TABLE #SupplierIdentification;
		IF OBJECT_ID('tempdb..#SupplierIdentificationPvt') IS NOT NULL
			DROP TABLE #SupplierIdentificationPvt;
		IF OBJECT_ID('tempdb..#SupplierIdentificationPvtB') IS NOT NULL
			DROP TABLE #SupplierIdentificationPvtB;

    	END
GO
