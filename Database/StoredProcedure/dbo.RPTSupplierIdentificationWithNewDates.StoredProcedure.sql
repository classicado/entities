USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierIdentificationWithNewDates]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		ELSABE
-- Create date: 
-- Description:	Get SupplierIdentification Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierIdentificationWithNewDates]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
   BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

 --declare @SupplierNumber varchar (11) = 'MAAA0000188'
		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;



		-- Get Data --
		;with  data as(
		SELECT   top 1  msi.[SupplierNumber],
					CASE WHEN msi.[IsActive] = 0 THEN 'No'  
						 WHEN msi.[IsActive] = '' THEN NULL 
						 WHEN msi.[IsActive] =1 THEN 'Yes' END AS [IsActive],
					CASE WHEN msi.[IsAssociated] = 0 
						THEN NULL  WHEN msi.[IsAssociated] = '' THEN NULL ELSE 'Yes' END AS [IsAssociated],
					mdsc.[Name] AS SupplierClassification,
					mdssc.Name AS [SupplierSubClassification],
					CASE WHEN msd.[LegalName] = ''
						 THEN NULL ELSE msd.[LegalName]  END AS [LegalName],
					CASE WHEN msd.[TradingName] = '' 
						THEN NULL ELSE msd.[TradingName]  END AS [TradingName],
					mdit.[Name] AS [IDType],
					msd.[IDTypeID],
					CASE WHEN msd.[SAIDNumber]= '' 
						THEN NULL ELSE msd.[SAIDNumber]  END AS [SAIDNumber],
					CASE WHEN msi.[SupplierInactiveReason]= '' 
						THEN NULL ELSE msi.[SupplierInactiveReason]  END AS [SupplierInactiveReason],
					mdc.Name AS [CountryOfOrigin],
					msd.[CountryOfOriginID],
					mdgt.Name AS GovernmentType,
					msd.[GovernmentTypeID],
					CASE WHEN msd.SupplierClassificationID <> 4 THEN NULL ELSE  mdbusi.Name END as BusinessStatus,
					CASE WHEN msi.[SupplierInactiveDate]= '' THEN NULL 
						 WHEN msi.[SupplierInactiveDate]= '1900-01-01 00:00:00.000' THEN NULL 
						 ELSE convert(varchar, msi.[SupplierInactiveDate],113)  END AS [SupplierInactiveDate],
					CASE WHEN msd.[ForeignIDNumber]= '' 
						THEN NULL ELSE msd.[ForeignIDNumber]  END AS [ForeignIDNumber],
					CASE WHEN msd.[ForeignPassportNumber]= '' 
						THEN NULL ELSE msd.[ForeignPassportNumber]  END AS [ForeignPassportNumber],
					CASE WHEN msd.[WorkPermitNumber]= '' 
						THEN NULL ELSE msd.[WorkPermitNumber]  END AS [WorkPermitNumber],
					CASE WHEN msd.[SACompanyNumber]= '' 
						THEN NULL ELSE msd.[SACompanyNumber]  END AS [SACompanyNumber],
					CASE WHEN msd.[ForeignCompanyRegistrationNumber]= '' 
						THEN NULL ELSE msd.[ForeignCompanyRegistrationNumber]  END AS [ForeignCompanyRegistrationNumber],
					CASE WHEN msd.[InternationalSecuritiesIdentificationNumber]= '' 
						THEN NULL ELSE msd.[InternationalSecuritiesIdentificationNumber]  END AS [InternationalSecuritiesIdentificationNumber],
					CASE WHEN msd.[SATrustRegistrationNumber]= '' 
						THEN NULL ELSE msd.[SATrustRegistrationNumber]  END AS [SATrustRegistrationNumber],
					CASE WHEN msd.[AccountingOfficerInternalIdentificationNumber]= '' 
						THEN NULL ELSE msd.[AccountingOfficerInternalIdentificationNumber]  END AS [AccountingOfficerInternalIdentificationNumber],
					
					case when  msd.registrationdate = ''  then null  
					WHEN msd.registrationdate = '1900-01-01 00:00:00.000' THEN NULL 
					else  convert(varchar, cast(msd.registrationdate as datetime),113) 
					end AS [Registration Date],
					
					dctdc.[Email] AS [CreatedUser],
					convert(varchar, msi.CreatedDate,113) AS CreatedDate ,
					dctde.[Email] AS [EditUser],
					convert(varchar, msi.EditDate,113) AS EditDate,
					 CASE when msf.Value = 1  AND SupplierFlagTypeID = 2 THEN 'Yes' ELSE 'No' END AS [Restricted Supplier],
					CASE WHEN rs.Reason = 'N/A' THEN NULL 
					WHEN msf.SupplierFlagTypeID = 2 and msf.SubsetID in( 1, 6) then rs.Reason end
					  AS RestrictionReason ,
					CASE WHEN rs.EffectiveDate = '1900-01-01 00:00:00.000' THEN NULL
						 ELSE  convert(varchar, rs.EffectiveDate,113) END AS RestrictionLastUploadDate,
					 case when msf.SupplierFlagTypeID = 1 then 'Yes' else 'No' end as GovernmentEmployee,	
					d.Department,
					CASE WHEN msf.LastValidationDate = '1900-01-01 00:00:00.000' THEN NULL
						 ELSE convert(varchar, msf.LastValidationDate,113) END  AS LastVerificationDate,
					CASE WHEN msd.[NonProfitOrganisationNumber]= '' THEN NULL ELSE msd.[NonProfitOrganisationNumber] END AS [NonProfitOrganisationNumber],
					CASE WHEN msi.HaveBankAccount = 0 THEN 'No'  when msi.HaveBankAccount = 1 then 'Yes' END AS HaveBankAccount,
					CASE WHEN msd.IsListedOnStockExchange = 1 THEN 'Yes' When msd.IsListedOnStockExchange = 0 THEN 'No' END AS IsListedOnStockExchange,
					CASE WHEN msd.IsOwnedByNaturalSAPerson = 1 THEN 'Yes' WHEN msd.IsOwnedByNaturalSAPerson = 0 THEN 'No' END AS IsOwnedByNaturalSAPerson,
					Case when  msd.[TotalAnnualTurnoverID]  = 0 THEN NULL ELSE mdbetat.Name  END AS[TotalAnnualTurnover],
					Case when msd.[FinancialYearStartDate] = '' THEN NULL ELSE  convert(varchar,msd.[FinancialYearStartDate],113)  END AS [FinancialYearStartDate]
	
		FROM     [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
		INNER JOIN dbo.MasterSupplierDetail msd WITH (NOLOCK)
			ON     msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			AND    msi.MasterSupplierIdentificationID = @SupplierIdentificationID
	--		AND    msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
		INNER JOIN    [dbo].[MDSupplierClassification] mdsc  WITH (NOLOCK)
		ON      msd.[SupplierClassificationID] = mdsc.[SupplierClassificationID]
		INNER JOIN    [dbo].[MDIDType] mdit   WITH (NOLOCK)
		ON      msd.IDTypeID = mdit.IDTypeID
		INNER JOIN    [dbo].[MDSupplierSubClassification] mdssc  WITH (NOLOCK)
		ON      msd.[SupplierSubClassificationID] = mdssc.[SupplierSubClassificationID]
		INNER JOIN    [dbo].[MDGovernmentType] mdgt  WITH (NOLOCK)
		ON      msd.[GovernmentTypeID] = mdgt.[GovernmentTypeID]
		INNER JOIN    [dbo].[MDCountry] mdc  WITH (NOLOCK)
		ON      msd.[CountryOfOriginID] = mdc.[CountryID]
		INNER JOIN    [dbo].[ContactDetails] dctdc  WITH (NOLOCK)
		ON      msd.[CreatedUserID] = dctdc.[UserID]
		INNER JOIN    [dbo].[ContactDetails] dctde  WITH (NOLOCK)
		ON      msd.[EditUserID] = dctde.[UserID]
		INNER JOIN	 [dbo].[MDBusinessStatus] mdbusi  WITH (NOLOCK)
		ON		mdbusi.BusinessStatusID = (SELECT TOP 1 CASE WHEN BusinessStatusID = 0 THEN 1 ELSE BusinessStatusID END AS BusinessStatusID
							FROM MasterSupplierDetail WITH (NOLOCK) WHERE MasterSupplierIdentificationID = @SupplierIdentificationID )
		LEFT JOIN MDBBBEETotalAnnualTurnover mdbetat  WITH (NOLOCK)
		ON mdbetat.TotalAnnualTurnoverID = msd.TotalAnnualTurnoverID
		inner join mastersupplierflag msf on msf.MasterSubsetID = msi.MasterSupplierIdentificationID
		left join MDRestrictedSuppliers rs on rs.IdentificationNumber = (CASE    WHEN MSD.idtypeid = 1	THEN MSD.SAIDNumber
	
WHEN MSD.idtypeid =2	THEN MSD.ForeignIDNumber
WHEN MSD.idtypeid =3	THEN MSD.ForeignPassportNumber
WHEN MSD.idtypeid =4	THEN msd.SACompanyNumber
WHEN MSD.idtypeid =5	THEN msd.ForeignCompanyRegistrationNumber
WHEN MSD.idtypeid =6	THEN msd.InternationalSecuritiesIdentificationNumber
WHEN MSD.idtypeid =7	THEN msd.SATrustRegistrationNumber
WHEN MSD.idtypeid =8	THEN msd.ForeignTrustRegistrationNumber
WHEN MSD.idtypeid =9	THEN MSD.WorkPermitNumber
WHEN MSD.idtypeid =11	THEN msd.NonProfitOrganisationNumber
ELSE MSD.SAIDNumber END)
		left join MasterGovEmployeeDepartment d on d.MasterSupplierFlagID = msf.MasterSupplierFlagID

		)
		-- Pivot Data --
		, SupplierIdentificationPvt as (select  *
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
				,CONVERT(SQL_VARIANT,[Registration Date]) AS [Registration date]
				,CONVERT(SQL_VARIANT,CreatedUser)  AS [Created by]
				,CONVERT(SQL_VARIANT,CreatedDate) AS [Created date]
				,CONVERT(SQL_VARIANT,EditUser) AS [Edit by]
				,CONVERT(SQL_VARIANT,EditDate) AS [Edit date]
				,CONVERT(SQL_VARIANT,[Restricted Supplier]) AS [Restricted Supplier]
				,CONVERT(SQL_VARIANT,RestrictionReason) AS [Restriction Reason]
				,CONVERT(SQL_VARIANT,RestrictionLastUploadDate) AS [Restriction Last Upload Date]
				,CONVERT(SQL_VARIANT,GovernmentEmployee) AS [Government Employee]	
				,CONVERT(SQL_VARIANT,Department) AS Department
				,CONVERT(SQL_VARIANT,LastVerificationDate) AS [Government Employee Last Verification Date]
				,CONVERT(SQL_VARIANT,HaveBankAccount) as [Have Bank Account]
				,CONVERT(SQL_VARIANT,[NonProfitOrganisationNumber]) AS [Non Profit Organisation Number]
				,CONVERT(SQL_VARIANT,IsListedOnStockExchange) as [Is supplier listed on stock exchange]
				,CONVERT(SQL_VARIANT,IsOwnedByNaturalSAPerson) AS [Is supplier owned by natural South African person]
				,CONVERT(SQL_VARIANT,[TotalAnnualTurnover]) AS [Total annual turnover]
				,CONVERT(SQL_VARIANT,[FinancialYearStartDate]) AS [Financial year start date]
			FROM data
			
			) Person 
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
				[Restriction Last Upload Date],
				[Government Employee],
				Department,
				[Government Employee Last Verification Date]
				--,[Is supplier listed on stock exchange]
				--,[Is supplier owned by natural South African person]
					)
					
					) AS TempPivot
					
					) 
		-- Create Commont Table expression to format data to fit report --
	,CTE AS
		(
			   SELECT 
					  C,
					  dense_rank() OVER (PARTITION BY C ORDER BY R) AS R,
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
										  SupplierIdentificationPvt
							 ) AS A
			   ) AS B
		)
		SELECT   DISTINCT   CTE1.Property AS PropertyCola,
					NULL AS Ba,
					CTE1.Value AS ValueCola,
					NULL AS Blank,
					CTE2.Property  AS PropertyColb,
					NULL AS Bi,
					CTE2.Value  AS ValueColb
		FROM        CTE AS CTE1
		inner JOIN   CTE AS CTE2
					ON     CTE2.C = 2
					AND    CTE2.R = CTE1.R
					and cte1.C = 1
		
		end
  --  END
GO
