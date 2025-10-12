USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierBBEEEDetailsCIPC]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTSupplierBBEEEDetailsCIPC]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


--	--	 Get Supplier Identification ID --
--declare @SupplierNumber varchar(11) = 'MAAA0000460'

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;



			
			
			/*B-BBEE Certificate From CIPC
BBBEE Certificate
None
Sworn Affidavit*/

--declare @SupplierNumber varchar(11) = 'MAAA0000504'
;WITH CTE AS (
SELECT 
--TOP 1 
 msi.SupplierNumber
 ,MSI.MasterSupplierIdentificationID
, mdbesc.Name as SectorCharter
, ssc.name  as SubSectorCharter 
, C.RecognitionPercentages
,mbed.[MasterBBBEEDetailsID]
      ,Case when mbed.[CertificateTypeID] = '' THEN NULL ELSE mbed.[CertificateTypeID]  END AS [CertificateTypeID]
	  ,Case  mbed.[CertificateTypeID] when  3 THEN 'B-BBEE Certificate From CIPC' when 1 then 'B-BBEE Certificate' when 4 then 'None' when 2 then 'Sworn Affidavit'   END AS [CertificateType]
      ,Case when mbed.[SectorCharterID] = '' THEN NULL ELSE mbed.[SectorCharterID] END AS [SectorCharterID]
      ,Case when mbed.[SubSectorCharterID] = '' THEN NULL ELSE mbed.[SubSectorCharterID] END AS [SubSectorCharterID]
      ,Case when mbed.[BBBEEVerificationRegulatorID] = '' THEN NULL ELSE mbed.[BBBEEVerificationRegulatorID] END AS [BBBEEVerificationRegulatorID]
      ,Case when mbed.[CertificateNumber] = '' THEN NULL ELSE mbed.[CertificateNumber]  END AS [CertificateNumber]
      ,Case when mbed.[CertificateIssueDate] = '' THEN NULL when mbed.[CertificateIssueDate] = '1900-01-01 00:00:00.000' THEN NULL ELSE  mbed.[CertificateIssueDate] END AS [CertificateIssueDate]
      ,Case when mbed.[CertificateIssueExpiryDate] = '' THEN NULL when mbed.[CertificateIssueExpiryDate] = '1900-01-01 00:00:00.000' THEN NULL ELSE  mbed.[CertificateIssueExpiryDate]  END AS [CertificateIssueExpiryDate]
      ,Case when mbed.[VerificationRegulatorName] = '' THEN NULL ELSE mbed.[VerificationRegulatorName]  END AS [VerificationRegulatorName]
	    ,Case when mbed.[VerificationRegulatorStatus] = '' THEN NULL ELSE mbed.[VerificationRegulatorStatus]  END AS [VerificationRegulatorStatus]
      , convert(varchar(15),[BlackOwnership]) as [BlackOwnership]
      , convert(varchar(15),[BlackWomanOwnership]) as [BlackWomanOwnership]
      ,Case when mbed.[IsAcceptUnderstandAffidavid] = 1 THEN 'Yes'  when mbed.[IsAcceptUnderstandAffidavid] = 0 THEN 'No' END AS [IsAcceptUnderstandAffidavid]
      ,Case when mbed.[CertificateSignByName] = '' THEN NULL ELSE mbed.[CertificateSignByName]   END AS [CertificateSignByName]
      ,Case when mbed.[CertificateSignDate] = '' THEN NULL when mbed.[CertificateSignDate] = '1900-01-01 00:00:00.000' THEN NULL ELSE  mbed.[CertificateSignDate]   END AS [CertificateSignDate]
      ,Case when mbed.[EditDate] = '' THEN NULL ELSE  mbed.[EditDate]  END AS [EditDate]
      ,Case when mbed.[EditUserID] = '' THEN NULL ELSE mbed.[EditUserID]  END AS [EditUserID]
	  ,Case when cde.Email  = '' THEN NULL ELSE cde.Email  END AS EditUser
      ,Case when mbed.[CreatedDate] = '' THEN NULL ELSE  mbed.[CreatedDate] END AS [CreatedDate]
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
      , (SELECT top 1 EconomicDevelopmentScore +
					[EmploymentEquityScore] +
					[SkillsDevelopmentScore]+
					[SocioEconomicDevelopmentScore]+
					[PreferentialProcurementScore]+
					[EmpowermentFinancingScore]+
					[EnterpriseDevelopmentScore]+
					[LandOwnershipScore]+
					[ManagementControlScore]+
					[OwnershipScore]+
					[ForeignOwnershipScore]+
					[AccessFinancialServicesScore] +
					(CASE WHEN EnterpriseSupplierDevelopmentScore IS NULL THEN 0 ELSE EnterpriseSupplierDevelopmentScore END )) as TotalScore
					, c.Name AS StatusLevelOfContributor
					,mdsva.Name AS SANASAccreditedAgency
					,mbed.LastValidationDate as LastVerificationDate					
					, mbed.BlackDisabled
					, mbed.BlackLivingInRuralAreas
					, mbed.BlackLivingInTownships
					, mbed.BlackMilitaryVeterans
					, mbed.BlackUnemployed
					, mbed.BlackYouth
					, mbed.BBBEEStatusID
					, mbed.SwornAffidavitExpiryDate
					, mbed.IsVerified
					, case  
			  	    	when isnull(s.BBBEEStatusID, 0) = 0    
			  	    		then (CASE WHEN cast(mbed.CertificateIssueExpiryDate as date) >= GETDATE() AND mbed.CertificateTypeID = 3 THEN 'Active' ELSE replace(s.Name, 'Invalid', '')  END )  
			  	    	ELSE   replace(s.Name, 'Invalid', '')
			  	      end
 					 as BBBEEStatus

FROM [dbo].[MasterBBBEEDetails] mbed  WITH (NOLOCK)
LEFT JOIN LinkMasterSupplierBBBEEDetails lmbed WITH (NOLOCK)  ON mbed.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
LEFT JOIN (SELECT TOP 1
                        [MasterSupplierIdentificationID], SupplierNumber
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        @SupplierNumber = SupplierNumber
                       AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmbed.[MasterSupplierIdentificationID]
LEFT JOIN  [dbo].[ContactDetails] cdc WITH (NOLOCK) ON   cdc.UserID = mbed.CreatedUserID
LEFT JOIN  [dbo].[ContactDetails] cde WITH (NOLOCK) ON   cde.UserID = mbed.EditUserID
LEFT JOIN MDBBBEEVerificationRegulator mdvebr  WITH (NOLOCK)
	ON mdvebr.BBBEEVerificationRegulatorID = mbed.BBBEEVerificationRegulatorID

LEFT JOIN MDBBBEESectorCharter mdbesc  WITH (NOLOCK)

	ON mdbesc.SectorCharterID= mbed.SectorCharterID
	left join MDBBBEESectorCharter ssc on ssc.SectorCharterID =  mbed.SubSectorCharterID
	LEFT JOIN MDBBBEESANASVerificationAgencies mdsva  WITH (NOLOCK)
	ON mdsva.SanasVerificationAgencyID = mbed.SANASAccreditedAgencyID
	LEFT join MDBBBEEStatusLevelOfContributor c on c.BBBEEStatusLevelOfContributorID = mbed.BBBEEStatusLevelOfContributorID	
	left join MDBBBEEStatus s on s.BBBEEStatusID = mbed.BBBEEStatusID

	
	)

SELECT   * FROM CTE 
	where cte.SupplierNumber is not null and cte.CertificateTypeID =3  		ORDER BY cte.EditDate desc		   END
GO
