USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierBBEEEDetailsSANASScores]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		ELSABE
-- Create date: 
-- Description:	Get Supplier BBEEE DETAILS 
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierBBEEEDetailsSANASScores]

@SupplierNumber varchar (11)
--,
--@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


	--	 Get Supplier Identification ID --
--declare @SupplierNumber varchar(11) = 'MAAA0000490'

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;





		-- Get Data --

DECLARE @MasterBBBEEDetails TABLE (
	[MasterBBBEEDetailsID] [int]NULL ,
	[CertificateTypeID] [int] NULL,
	[CertificateType] [varchar](300) null,---
	[SectorCharterID] [int] NULL,
	[SectorCharter] [varchar](300) null,---
	[SubSectorCharterID] [int] NULL,
	[SubSectorCharter] [varchar](300) null,---
	[BBBEEVerificationRegulatorID] [int] NULL,
	[BBBEEVerificationRegulator] [varchar](300) null,---
	[CertificateNumber] [varchar](100)  NULL,
	[CertificateIssueDate] varchar(30)   NULL,
	[CertificateIssueExpiryDate] varchar(30) NULL ,
	[VerificationRegulatorName] [varchar](100)NULL ,
	[VerificationRegulatorFirmName] [varchar](100)NULL ,
	[VerificationRegulatorFirmPracticeNumber] [varchar](100)NULL ,
	[VerificationRegulatorStatus] [varchar](100)NULL ,
	[BBBEEStatusLevelOfContributorID] [int] NULL,
	[BBBEEStatusLevelOfContributor] [varchar](300) null,---
	[BBBEEProcurementRecognition] [varchar](15) null,---
	[BlackOwnership] varchar(15) NULL ,
	[BlackWomanOwnership] varchar(15)NULL ,
	[IsAcceptUnderstandAffidavid] varchar (5)NULL ,
	[CertificateSignByName] [varchar](100)NULL ,
	[CertificateSignDate] varchar(30)  NULL,
	[EditDate] varchar(30)   NULL,
	[EditUserID] [int]  NULL,
	EditUser  [varchar](100)NULL ,
	CreatedUser [varchar](100)NULL ,
	[CreatedDate] varchar(30)   NULL,
	[CreatedUserID] [int]  NULL,
	[ValueAddingSupplier]  varchar (5)NULL ,
	[AccountingOfficer] [varchar](100) NULL,
	[SAIPANumber] [varchar](100) NULL,
	[SAICANumber] [varchar](100) NULL,
	[AccessFinancialServicesScore]  varchar (10) NULL,
	[EconomicDevelopmentScore]  varchar (10) NULL,
	[TotalScore]  varchar (10) NULL,
	[EmploymentEquityScore]  varchar (10) NULL,
	[EmpoweringSupplier]  varchar (10)NULL ,
	[EmpowermentFinancingScore]  varchar (10) NULL,
	[EnterpriseDevelopmentScore]  varchar (10) NULL,
	[FinancialYearEndDate] varchar(30)  NULL,
	[ForeignOwnershipScore]  varchar (10) NULL,
	[IRBARegisteredAuditorID] [int] NULL,
	[IRBAAuditFirm]  [varchar](300) null,---
	[IRBAAuditorName]	 [varchar](300) null,---
	[IRBANumber]	 [varchar](300) null,---
	[IRBAPracticeNumber] [varchar](300) null,---
	[LandOwnershipScore]  varchar (10) NULL,
	[ManagementControlScore]  varchar (10) NULL,
	[OwnershipScore]  varchar (10) NULL,
	[PreferentialProcurementScore]  varchar (10) NULL,
	[SANASAccreditedAgencyID] [int] NULL,
	[SANASAccreditedAgency] [varchar](300) null,---
	[SkillsDevelopmentScore]  varchar (10) NULL,
	[SocioEconomicDevelopmentScore]  varchar (10) NULL,
	[EnterpriseSupplierDevelopmentScore]varchar (10) NULL,
	[TotalAnnualTurnoverID] [int] NULL,
	[BBBEEStatus] varchar (25) null)



INSERT INTO @MasterBBBEEDetails (
	[MasterBBBEEDetailsID] ,
	[CertificateTypeID],
	[SectorCharterID],
	[SubSectorCharterID],
	[BBBEEVerificationRegulatorID],
	[CertificateNumber],
	[CertificateIssueDate],
	[CertificateIssueExpiryDate],
	[VerificationRegulatorName] ,
	[VerificationRegulatorFirmName] ,
	[VerificationRegulatorFirmPracticeNumber] ,
	[VerificationRegulatorStatus] ,
	[BBBEEStatusLevelOfContributorID],
	[BlackOwnership] ,
	[BlackWomanOwnership],
	[IsAcceptUnderstandAffidavid] ,
	[CertificateSignByName],
	[CertificateSignDate],
	[EditDate],
	[EditUserID],
	EditUser,
	[CreatedDate],
	[CreatedUserID],
	CreatedUser,
	[ValueAddingSupplier],
	[AccountingOfficer],
	[SAIPANumber],
	[SAICANumber],
	[AccessFinancialServicesScore],
	[EconomicDevelopmentScore],
	[EmploymentEquityScore],
	[EmpoweringSupplier],
	[EmpowermentFinancingScore],
	[EnterpriseDevelopmentScore],
	[FinancialYearEndDate],
	[ForeignOwnershipScore],
	[IRBARegisteredAuditorID],
	[LandOwnershipScore],
	[ManagementControlScore],
	[OwnershipScore],
	[PreferentialProcurementScore],
	[SANASAccreditedAgencyID],
	[SkillsDevelopmentScore],
	[SocioEconomicDevelopmentScore],
	[EnterpriseSupplierDevelopmentScore],
	[BBBEEStatus])
SELECT TOP 1 mbed.[MasterBBBEEDetailsID]
      ,Case when mbed.[CertificateTypeID] = '' THEN NULL ELSE mbed.[CertificateTypeID]  END AS [CertificateTypeID]
      ,Case when mbed.[SectorCharterID] = '' THEN NULL ELSE mbed.[SectorCharterID] END AS [SectorCharterID]
      ,Case when mbed.[SubSectorCharterID] = '' THEN NULL ELSE mbed.[SubSectorCharterID] END AS [SubSectorCharterID]
      ,Case when mbed.[BBBEEVerificationRegulatorID] = '' THEN NULL ELSE mbed.[BBBEEVerificationRegulatorID] END AS [BBBEEVerificationRegulatorID]
      ,Case when mbed.[CertificateNumber] = '' THEN NULL ELSE mbed.[CertificateNumber]  END AS [CertificateNumber]
      ,Case when mbed.[CertificateIssueDate] = '' THEN NULL when mbed.[CertificateIssueDate] = '1900-01-01 00:00:00.000' THEN NULL ELSE convert(varchar, mbed.[CertificateIssueDate],113)  END AS [CertificateIssueDate]
      ,Case when mbed.[CertificateIssueExpiryDate] = '' THEN NULL when mbed.[CertificateIssueExpiryDate] = '1900-01-01 00:00:00.000' THEN NULL ELSE  convert(varchar,mbed.[CertificateIssueExpiryDate],113)  END AS [CertificateIssueExpiryDate]
      ,Case when mbed.[VerificationRegulatorName] = '' THEN NULL ELSE mbed.[VerificationRegulatorName]  END AS [VerificationRegulatorName]
      ,Case when mbed.[VerificationRegulatorFirmName] = '' THEN NULL ELSE mbed.[VerificationRegulatorFirmName]  END AS  [VerificationRegulatorFirmName]
      ,Case when mbed.[VerificationRegulatorFirmPracticeNumber] = '' THEN NULL ELSE mbed.[VerificationRegulatorFirmPracticeNumber]  END AS [VerificationRegulatorFirmPracticeNumber]
      ,Case when mbed.[VerificationRegulatorStatus] = '' THEN NULL ELSE mbed.[VerificationRegulatorStatus]  END AS [VerificationRegulatorStatus]
      ,Case when mbed.[BBBEEStatusLevelOfContributorID] = '' THEN NULL ELSE mbed.[BBBEEStatusLevelOfContributorID]  END AS [BBBEEStatusLevelOfContributorID]
      , convert(varchar(15),[BlackOwnership])
      , convert(varchar(15),[BlackWomanOwnership])
      ,Case when mbed.[IsAcceptUnderstandAffidavid] = 1 THEN 'Yes'  when mbed.[IsAcceptUnderstandAffidavid] = 0 THEN 'No' END AS [IsAcceptUnderstandAffidavid]
      ,Case when mbed.[CertificateSignByName] = '' THEN NULL ELSE mbed.[CertificateSignByName]   END AS [CertificateSignByName]
      ,Case when mbed.[CertificateSignDate] = '' THEN NULL when mbed.[CertificateSignDate] = '1900-01-01 00:00:00.000' THEN NULL ELSE  convert(varchar,mbed.[CertificateSignDate],113)   END AS [CertificateSignDate]
      ,Case when mbed.[EditDate] = '' THEN NULL ELSE   convert(varchar,mbed.[EditDate],113)   END AS [EditDate]
      ,Case when mbed.[EditUserID] = '' THEN NULL ELSE mbed.[EditUserID]  END AS [EditUserID]
	  ,Case when cde.Email  = '' THEN NULL ELSE cde.Email  END AS EditUser
      ,Case when mbed.[CreatedDate] = '' THEN NULL ELSE  convert(varchar,mbed.[CreatedDate],113)  END AS [CreatedDate]
      ,Case when mbed.[CreatedUserID] = '' THEN NULL ELSE mbed.[CreatedUserID]  END AS [CreatedUserID]
	  ,Case when cdc.Email = '' THEN NULL ELSE cdc.Email  END AS CreatedUser
      ,Case  when mbed.[ValueAddingSupplier] = 1 THEN 'Yes'when mbed.[ValueAddingSupplier] = 0 THEN 'No' END AS [ValueAddingSupplier]
      ,Case when mbed.[AccountingOfficer] = '' THEN NULL ELSE mbed.[AccountingOfficer]  END AS [AccountingOfficer]
      ,Case when mbed.[SAIPANumber] = '' THEN NULL ELSE mbed.[SAIPANumber]  END AS [SAIPANumber]
      ,Case when mbed.[SAICANumber] = '' THEN NULL ELSE mbed.[SAICANumber]   END AS [SAICANumber]
      ,Case when mbed.[AccessFinancialServicesScore] = 0.00 THEN 0.00 WHEN [AccessFinancialServicesScore] IS NULL THEN 0.00 ELSE mbed.[AccessFinancialServicesScore]  END AS [AccessFinancialServicesScore]
      ,Case when mbed.[EconomicDevelopmentScore] = 0.00 THEN 0.00 WHEN [EconomicDevelopmentScore] IS NULL THEN 0.00 ELSE mbed.[EconomicDevelopmentScore]  END AS [EconomicDevelopmentScore]
      ,Case when mbed.[EmploymentEquityScore] = 0.00 THEN 0.00 WHEN [EmploymentEquityScore] IS NULL THEN 0.00 ELSE mbed.[EmploymentEquityScore]  END AS [EmploymentEquityScore]
      ,Case  when mbed.[EmpoweringSupplier] = 1 THEN 'Yes' when mbed.[EmpoweringSupplier] = 0 THEN 'No' END AS [EmpoweringSupplier]
      ,Case when mbed.[EmpowermentFinancingScore] = 0.00 THEN 0.00 WHEN [EmpowermentFinancingScore] IS NULL THEN 0.00 ELSE mbed.[EmpowermentFinancingScore]  END AS [EmpowermentFinancingScore]
	  ,Case when mbed.[EnterpriseDevelopmentScore] = 0.00 THEN 0.00 WHEN [EnterpriseDevelopmentScore] IS NULL THEN 0.00 ELSE mbed.[EnterpriseDevelopmentScore]  END AS [EnterpriseDevelopmentScore]
      ,NULL AS [FinancialYearEndDate]
      ,Case when mbed.[ForeignOwnershipScore] = 0.00 THEN 0.00 WHEN [ForeignOwnershipScore] IS NULL THEN 0.00 ELSE mbed.[ForeignOwnershipScore]  END AS[ForeignOwnershipScore]
      ,Case when mbed.[IRBARegisteredAuditorID] = '' THEN NULL ELSE mbed.[IRBARegisteredAuditorID]  END AS[IRBARegisteredAuditorID]
      ,Case when mbed.[LandOwnershipScore] = 0.00 THEN 0.00 WHEN [LandOwnershipScore] IS NULL THEN 0.00 ELSE mbed.[LandOwnershipScore]  END AS[LandOwnershipScore]
      ,Case when mbed.[ManagementControlScore] = 0.00 THEN 0.00 WHEN [ManagementControlScore] IS NULL THEN 0.00 ELSE mbed.[ManagementControlScore]  END AS [ManagementControlScore]
      ,Case when mbed.[OwnershipScore] = 0.00 THEN 0.00 WHEN [OwnershipScore] IS NULL THEN 0.00 ELSE mbed.[OwnershipScore]  END AS [OwnershipScore]
      ,Case when mbed.[PreferentialProcurementScore] = 0.00 THEN 0.00 WHEN [PreferentialProcurementScore] IS NULL THEN 0.00 ELSE mbed.[PreferentialProcurementScore]  END AS [PreferentialProcurementScore]
      ,Case when mbed.[SANASAccreditedAgencyID] = '' THEN NULL ELSE mbed.[SANASAccreditedAgencyID]  END AS [SANASAccreditedAgencyID]
      ,Case when mbed.[SkillsDevelopmentScore] = 0.00 THEN 0.00 WHEN [SkillsDevelopmentScore] IS NULL THEN 0.00 ELSE mbed.[SkillsDevelopmentScore]  END AS [SkillsDevelopmentScore]
      ,Case when mbed.[SocioEconomicDevelopmentScore] = 0.00 THEN 0.00 WHEN [SocioEconomicDevelopmentScore] IS NULL THEN 0.00 ELSE mbed.[SocioEconomicDevelopmentScore]  END AS [SocioEconomicDevelopmentScore]
	  ,Case when mbed.[EnterpriseSupplierDevelopmentScore] = 0.00 THEN 0.00 WHEN [EnterpriseSupplierDevelopmentScore] IS NULL THEN 0.00 ELSE mbed.EnterpriseSupplierDevelopmentScore END AS EnterpriseSupplierDevelopmentScore
	  , s.Name as BBBEEStatus
      
FROM [dbo].[MasterBBBEEDetails] mbed  WITH (NOLOCK)
INNER JOIN LinkMasterSupplierBBBEEDetails lmbed WITH (NOLOCK)  ON mbed.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
INNER JOIN (SELECT
                        [MasterSupplierIdentificationID]
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        MasterSupplierIdentificationID = @SupplierIdentificationID
                    -- AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmbed.[MasterSupplierIdentificationID]
INNER JOIN  [dbo].[ContactDetails] cdc WITH (NOLOCK) ON   cdc.UserID = mbed.CreatedUserID
INNER JOIN  [dbo].[ContactDetails] cde WITH (NOLOCK) ON   cde.UserID = mbed.EditUserID
	left join MDBBBEEStatus s on s.BBBEEStatusID = mbed.BBBEEStatusID
ORDER BY mbed.EditDate desc;


	UPDATE A SET [SectorCharter]= name 
	FROM @MasterBBBEEDetails a  INNER JOIN MDBBBEESectorCharter mdbesc  WITH (NOLOCK)
	ON mdbesc.SectorCharterID= a.SectorCharterID;

	UPDATE A SET [BBBEEVerificationRegulator] = name 
	FROM @MasterBBBEEDetails a  INNER JOIN MDBBBEEVerificationRegulator mdvebr  WITH (NOLOCK)
	ON mdvebr.BBBEEVerificationRegulatorID = a.BBBEEVerificationRegulatorID;

	UPDATE A SET [BBBEEStatusLevelOfContributor] = name ,[BBBEEProcurementrecognition] = CONVERT(VARCHAR,mdbesloc.RecognitionPercentages)+'%'
	FROM @MasterBBBEEDetails a  INNER JOIN MDBBBEEStatusLevelOfContributor mdbesloc  WITH (NOLOCK)
	ON mdbesloc.BBBEEStatusLevelOfContributorID = a.BBBEEStatusLevelOfContributorID;

	UPDATE A SET a.[IRBAAuditFirm]= mdbeira.[AuditFirm],a.[IRBAAuditorName]= mdbeira.[AuditorName] ,a.[IRBANumber] =mdbeira.[IRBANumber],
	a.[IRBAPracticeNumber] = mdbeira.[PracticeNumber] FROM @MasterBBBEEDetails a  INNER JOIN MDBBBEEIRBARegisteredAuditors mdbeira  WITH (NOLOCK)
	ON mdbeira.IRBARegisteredAuditorID = a.IRBARegisteredAuditorID;

	UPDATE A SET [SANASAccreditedAgency] = name 
	FROM  @MasterBBBEEDetails a  INNER JOIN MDBBBEESANASVerificationAgencies mdsva  WITH (NOLOCK)
	ON mdsva.SanasVerificationAgencyID = a.SANASAccreditedAgencyID;
	

	UPDATE A SET [SubSectorCharter] = name 
	FROM @MasterBBBEEDetails a  INNER JOIN MDBBBEESectorCharter mdbescb  WITH (NOLOCK)
	ON mdbescb.ParentSectorCharterID= a.SubSectorCharterID;

	UPDATE @MasterBBBEEDetails SET TotalScore = (SELECT top 1 EconomicDevelopmentScore +					
					[SkillsDevelopmentScore]+
					[SocioEconomicDevelopmentScore]+					
					[EmpowermentFinancingScore]+				
					[LandOwnershipScore]+
					[ManagementControlScore]+
					[OwnershipScore]+
					[ForeignOwnershipScore]+
					[AccessFinancialServicesScore] +
					(CASE WHEN EnterpriseSupplierDevelopmentScore IS NULL THEN 0 ELSE EnterpriseSupplierDevelopmentScore END )
					FROM [MasterBBBEEDetails] a  WITH (NOLOCK)
					INNER JOIN LinkMasterSupplierBBBEEDetails b  WITH (NOLOCK) ON 	a.MasterBBBEEDetailsID=b.MasterBBBEEDetailsID
					And b.MasterSupplierIdentificationID = @SupplierIdentificationID
					)

update @MasterBBBEEDetails 
set [CertificateTypeID] = NULL,
	[SectorCharterID] = NULL,
	[SubSectorCharterID] = NULL,
	[BBBEEVerificationRegulatorID] = NULL,
	[CertificateNumber] = NULL,
	[CertificateIssueDate] = NULL,
	[CertificateIssueExpiryDate] = NULL,
	[VerificationRegulatorName] = NULL,
	[VerificationRegulatorFirmName] = NULL,
	[VerificationRegulatorFirmPracticeNumber] = NULL,
	[VerificationRegulatorStatus] = NULL,
	[BBBEEStatusLevelOfContributorID] = NULL,
	[BlackOwnership] = NULL,
	[BlackWomanOwnership] = NULL,
	[IsAcceptUnderstandAffidavid] = NULL,
	[CertificateSignByName] = NULL,
	[CertificateSignDate] = NULL,
	[ValueAddingSupplier] = NULL,
	[BBBEEStatusLevelOfContributor]= NULL,
	[BBBEEProcurementrecognition] = NULL,
	[AccountingOfficer] = NULL,
	[SAIPANumber] = NULL,
	[SAICANumber] = NULL,
	[AccessFinancialServicesScore] = NULL,
	[EconomicDevelopmentScore] = NULL,
	[EmploymentEquityScore] = NULL,
	[EmpoweringSupplier] = NULL,
	[EmpowermentFinancingScore] = NULL,
	[EnterpriseDevelopmentScore] = NULL,
	[FinancialYearEndDate] = NULL,
	[ForeignOwnershipScore] = NULL,
	[LandOwnershipScore] = NULL,
	[ManagementControlScore] = NULL,
	[OwnershipScore] = NULL,
	[PreferentialProcurementScore] = NULL,
	[SkillsDevelopmentScore] = NULL,
	[SocioEconomicDevelopmentScore] = NULL,
	[EnterpriseSupplierDevelopmentScore] = NULL,
	TotalScore = NULL
	, [BBBEEStatus] = Null
FROM @MasterBBBEEDetails
 WHERE CertificateTypeID = 4


 

update @MasterBBBEEDetails 
set 
	[AccessFinancialServicesScore] = CASE WHEN  [AccessFinancialServicesScore] = '0.00' THEN NULL ELSE [AccessFinancialServicesScore]  END ,
	[EconomicDevelopmentScore] = CASE WHEN [EconomicDevelopmentScore] = '0.00'  THEN NULL ELSE  [EconomicDevelopmentScore] END ,
	[EmploymentEquityScore] = CASE WHEN [EmploymentEquityScore] = '0.00'  THEN NULL ELSE [EmploymentEquityScore]  END ,
	[EmpowermentFinancingScore] = CASE WHEN  [EmpowermentFinancingScore] = '0.00'  THEN NULL ELSE  [EmpowermentFinancingScore] END ,
	[EnterpriseDevelopmentScore] = CASE WHEN  [EnterpriseDevelopmentScore] = '0.00'  THEN NULL ELSE [EnterpriseDevelopmentScore]  END ,
	[ForeignOwnershipScore] = CASE WHEN [ForeignOwnershipScore] = '0.00'  THEN NULL ELSE [ForeignOwnershipScore]  END ,
	[LandOwnershipScore] = CASE WHEN  [LandOwnershipScore]= '0.00'  THEN NULL ELSE  [LandOwnershipScore] END ,
	[ManagementControlScore] = CASE WHEN  [ManagementControlScore] = '0.00'  THEN NULL ELSE [ManagementControlScore]  END ,
	[OwnershipScore] = CASE WHEN [OwnershipScore] = '0.00'  THEN NULL ELSE [OwnershipScore]  END ,
	[PreferentialProcurementScore] = CASE WHEN  [PreferentialProcurementScore] = '0.00'  THEN NULL ELSE [PreferentialProcurementScore]  END ,
	[SkillsDevelopmentScore] = CASE WHEN [SkillsDevelopmentScore] = '0.00'  THEN NULL ELSE [SkillsDevelopmentScore]  END ,
	[SocioEconomicDevelopmentScore] = CASE WHEN [SocioEconomicDevelopmentScore] = '0.00'  THEN NULL ELSE [SocioEconomicDevelopmentScore]  END ,
	[EnterpriseSupplierDevelopmentScore] = CASE WHEN [EnterpriseSupplierDevelopmentScore] = '0.00'  THEN NULL ELSE [EnterpriseSupplierDevelopmentScore]  END ,
	TotalScore = CASE WHEN  TotalScore = '0.00'  THEN NULL ELSE TotalScore  END ,
	[BBBEEStatus] = CASE WHEN  [BBBEEStatus] = '0.00'  THEN NULL ELSE [BBBEEStatus]  END 
	
FROM @MasterBBBEEDetails
 WHERE CertificateTypeID <> 4




		-- Pivot Data --
		SELECT   
		  [MasterBBBEEDetailsID], TempPivot.Property, TempPivot.Value 
		INTO #SupplierBBBEEPvt
		FROM   
		  (SELECT   [MasterBBBEEDetailsID],					
					CONVERT(SQL_VARIANT,CreatedUser) AS [Created by],
					CONVERT(SQL_VARIANT,CreatedDate) AS [Created date],
					CONVERT(SQL_VARIANT,EditUser) AS [Edit by],
					CONVERT(SQL_VARIANT,EditDate) AS [Edit date],
					CONVERT(SQL_VARIANT,[AccessFinancialServicesScore]) AS [Access Financial Services Score],
					CONVERT(SQL_VARIANT,[EmpowermentFinancingScore]) AS [Empowerment Financing Score],
					CONVERT(SQL_VARIANT ,[ForeignOwnershipScore]) AS [Foreign Ownership Score],
					CONVERT(SQL_VARIANT,[LandOwnershipScore]) AS [Land Ownership Score],
					CONVERT(SQL_VARIANT ,[ManagementControlScore]) AS [Management Control Score],
					CONVERT(SQL_VARIANT,[OwnershipScore]) AS [Ownership Score],
					CONVERT(SQL_VARIANT,[SkillsDevelopmentScore]) AS [Skills Development Score],
					CONVERT(SQL_VARIANT,[EnterpriseSupplierDevelopmentScore]) AS [Enterprise Supplier Development Score],
					CONVERT(SQL_VARIANT,TotalScore) AS [Total Score],
					CONVERT(SQL_VARIANT,[SocioEconomicDevelopmentScore] ) AS [Socio-Economic Development Score],
					CONVERT(SQL_VARIANT,[BBBEEStatus] ) as [Status]
		   FROM @MasterBBBEEDetails) Person
		  UNPIVOT (Value For Property In (
						[Skills Development Score],
					[Socio-Economic Development Score],
					[Empowerment Financing Score],
					[Land Ownership Score],
					[Management Control Score],
					[Ownership Score],
					[Foreign Ownership Score],
					[Access Financial Services Score],
					[Enterprise Supplier Development Score],
					[Total Score],
					[Created by],
					[Created date],
					[Edit by],
					[Edit date]
					, [Status])) AS TempPivot;

			-- Create Commont Table expression to format data to fit report --
		WITH CTE AS   
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY [MasterBBBEEDetailsID], C ORDER BY SR) AS R,
					  DENSE_RANK() OVER (ORDER BY [MasterBBBEEDetailsID]) AS B,
					  [MasterBBBEEDetailsID],
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY SR) AS C,
							 SR,
							 [MasterBBBEEDetailsID],
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER() OVER (PARTITION BY [MasterBBBEEDetailsID] ORDER BY (SELECT 0)) AS SR,
										  [MasterBBBEEDetailsID],
										  Property,
										  Value
								   FROM
										  #SupplierBBBEEPvt
							 ) AS A
			   ) AS B
		), CTEWITHBLANKS AS 
		(
			SELECT 
						CTE1.[MasterBBBEEDetailsID],
						CTE1.B,
						CTE1.R,
						CTE1.Property AS Col1Property,
						CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			LEFT JOIN   CTE AS CTE2
						ON     CTE2.C = 2
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE1.C = 1
			UNION
				SELECT 
						CTE2.[MasterBBBEEDetailsID],
						CTE2.B,
						CTE2.R,
						CTE1.Property AS Col1Property,
						CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			RIGHT JOIN   CTE AS CTE2
						ON     CTE1.C = 1
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE2.C = 2
			UNION
			SELECT DISTINCT CTE.[MasterBBBEEDetailsID],
							CTE.B,
							100 AS R,
							'',
							'',
							'',
							'',
							''
			FROM			CTE
		),
		CTEAddrType AS 
		(
			SELECT sadr.[MasterBBBEEDetailsID], 
			NULL  AS AddressType, 
			'' AS Col2, 
			'' AS Col3, 
			'' AS Col4, 
			'' AS Col5, 
			'' AS Col6, 
			'' AS Col7 
			FROM @MasterBBBEEDetails sadr 
	  INNER JOIN CTEWITHBLANKS 
			  ON sadr.[MasterBBBEEDetailsID] = CTEWITHBLANKS.[MasterBBBEEDetailsID]
		),
		FinalCTE AS 
		(
		SELECT DISTINCT
					CTEAddrType.[MasterBBBEEDetailsID],
					0 AS B,
					0 AS R,
					AddressType AS Col1Property,
					Col2 AS Ba,
					Col3 AS Col1Val,
					Col4 AS Blank,
					Col5 AS Col2Property,
					Col6 AS Bi,
					Col7 AS Col2Val
		FROM		CTEAddrType
		INNER JOIN CTEWITHBLANKS
				ON CTEAddrType.[MasterBBBEEDetailsID] = CTEWITHBLANKS.[MasterBBBEEDetailsID]
		UNION
		SELECT	[MasterBBBEEDetailsID],
				B,
				R,
				Col1Property,
				'' AS Ba,
				Col1Val,
				Blank,
				Col2Property,
				'' AS Bi,
				Col2Val
		FROM	CTEWITHBLANKS
		) 
		SELECT
			Col1Property,
			Ba,
			Col1Val,
			Blank,
			Col2Property,
			Bi,
			Col2Val
		FROM	FinalCTE
		ORDER BY	[MasterBBBEEDetailsID],B,R

	-- Drop temp Tables --

		IF OBJECT_ID('tempdb..#SupplierBBBEEPvt') IS NOT NULL
			DROP TABLE #SupplierBBBEEPvt;
end

GO
