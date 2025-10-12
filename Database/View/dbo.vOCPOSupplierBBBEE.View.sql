USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOSupplierBBBEE]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of supplier bee 
-- =============================================

CREATE VIEW [dbo].[vOCPOSupplierBBBEE]
AS
	
	select msi.MasterSupplierIdentificationID, msi.SupplierNumber
		,bee.*
	 from MasterSupplierIdentification msi
	inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
	outer apply
	(
		SELECT top 1
		mdbect.code   AS [CertificateTypeCode]
		,mdvebr.code   AS [VerificationRegulatorCode]
		,Case when Mastermbed.[CertificateNumber] = '' THEN NULL ELSE Mastermbed.[CertificateNumber]  END AS [CertificateNumber]
		,Case when Mastermbed.[CertificateIssueDate] = '' THEN NULL ELSE  Mastermbed.[CertificateIssueDate] END AS [CertificateIssueDate]
		,Case when Mastermbed.[CertificateIssueExpiryDate] = '' THEN NULL ELSE Mastermbed.[CertificateIssueExpiryDate] END AS [CertificateExpiryDate]
		,Case when mbed.BBBEEStatusLevelOfContributorID  = '' THEN NULL ELSE mdbesloc.code  END AS [StatusLevelOfContributorCode]
		, convert(varchar(15), Mastermbed.[BlackOwnership]) as [BlackOwnership]
		, convert(varchar(15), Mastermbed.[BlackWomanOwnership]) as [BlackWomanOwnership]
		,Case when Mastermbed.[IsAcceptUnderstandAffidavid] = 1 THEN 'true'  when Mastermbed.[IsAcceptUnderstandAffidavid] = 0 THEN 'false' END AS [IsAcceptUnderstandAffidavid]
		,Case when Mastermbed.[CertificateSignByName] = '' THEN NULL ELSE Mastermbed.[CertificateSignByName]   END AS [CertificateSignedBy]
		,Case when Mastermbed.[CertificateSignDate] = '' THEN NULL ELSE Mastermbed.[CertificateSignDate]   END AS [CertificateSignDate]
		,mdbesc.code  AS [SectorCharterCode]
		,mdbescb.code  AS [SubSectorCharterCode]
		,Case  when Mastermbed.[ValueAddingSupplier] = 1 THEN 'true'when Mastermbed.[ValueAddingSupplier] = 0 THEN 'false' END AS [ValueAddingSupplier]
		,Case  when Mastermbed.[EmpoweringSupplier] = 1 THEN 'true' when Mastermbed.[EmpoweringSupplier] = 0 THEN 'false' END AS [EmpoweringSupplier]
		,mdbeira.Code   AS[IRBARegisteredAuditorCode]
		,mdsva.Code   AS [SANASAccreditedAgencyCode]
		,Case when Mastermbed.[OwnershipScore] = 0.00 THEN 0.00 WHEN Mastermbed.[OwnershipScore] IS NULL THEN 0.00 ELSE Mastermbed.[OwnershipScore]  END AS [OwnershipScore]
		,Case when Mastermbed.[ManagementControlScore] = 0.00 THEN 0.00 WHEN Mastermbed.[ManagementControlScore] IS NULL THEN 0.00 ELSE Mastermbed.[ManagementControlScore]  END AS [ManagementControlScore]
		,Case when Mastermbed.[EmploymentEquityScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EmploymentEquityScore] IS NULL THEN 0.00 ELSE Mastermbed.[EmploymentEquityScore]  END AS [EmploymentEquityScore]
		,Case when Mastermbed.[SkillsDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[SkillsDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[SkillsDevelopmentScore]  END AS [SkillsDevelopmentScore]
		,Case when Mastermbed.[PreferentialProcurementScore] = 0.00 THEN 0.00 WHEN Mastermbed.[PreferentialProcurementScore] IS NULL THEN 0.00 ELSE Mastermbed.[PreferentialProcurementScore]  END AS [PreferentialProcurementScore]
		,Case when Mastermbed.[EnterpriseDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EnterpriseDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[EnterpriseDevelopmentScore]  END AS [EnterpriseDevelopmentScore]
		,Case when Mastermbed.[SocioEconomicDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[SocioEconomicDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[SocioEconomicDevelopmentScore]  END AS [SocioEconomicDevelopmentScore]
		,Case when Mastermbed.[EnterpriseSupplierDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EnterpriseSupplierDevelopmentScore] IS NULL THEN 0.00 ELSE mbed.EnterpriseSupplierDevelopmentScore END AS EnterpriseSupplierDevelopmentScore
		,Case when Mastermbed.[LandOwnershipScore] = 0.00 THEN 0.00 WHEN Mastermbed.[LandOwnershipScore] IS NULL THEN 0.00 ELSE Mastermbed.[LandOwnershipScore]  END AS[LandOwnershipScore]
		,Case when Mastermbed.[EmpowermentFinancingScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EmpowermentFinancingScore] IS NULL THEN 0.00 ELSE Mastermbed.[EmpowermentFinancingScore]  END AS [EmpowermentFinancingScore]
		,Case when Mastermbed.[AccessFinancialServicesScore] = 0.00 THEN 0.00 WHEN Mastermbed.[AccessFinancialServicesScore] IS NULL THEN 0.00 ELSE Mastermbed.[AccessFinancialServicesScore]  END AS [AccessFinancialServicesScore]
		,Case when Mastermbed.[EconomicDevelopmentScore] = 0.00 THEN 0.00 WHEN Mastermbed.[EconomicDevelopmentScore] IS NULL THEN 0.00 ELSE Mastermbed.[EconomicDevelopmentScore]  END AS [EconomicDevelopmentScore]
		,Case when Mastermbed.[ForeignOwnershipScore] = 0.00 THEN 0.00 WHEN Mastermbed.[ForeignOwnershipScore] IS NULL THEN 0.00 ELSE Mastermbed.[ForeignOwnershipScore]  END AS[ForeignOwnershipScore]
		,mdvs.Code  StatusTypeCode -- v2 2017-01-14
		,Mastermbed.LastValidationDate LastVerificationDate -- v2 2017-01-14
		,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
 		,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
		,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
		,Case when Mastermbed.[CreatedDate] = '' THEN NULL ELSE  Mastermbed.[CreatedDate]  END AS [CreatedDate]                
		,Case when Mastermbed.[EditDate] = '' THEN NULL ELSE  Mastermbed.[EditDate]  END AS [EditDate]

			FROM [dbo].[MasterBBBEEDetails] mbed  WITH (NOLOCK)
			INNER JOIN LinkMasterSupplierBBBEEDetails lmbed WITH (NOLOCK)  ON lmbed.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID 
			AND mbed.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
			INNER JOIN MDBBBEECertificateType mdbect  WITH (NOLOCK) ON mdbect.CertificateTypeID =mbed.CertificateTypeID
			left JOIN MDBBBEEStatusLevelOfContributor mdbesloc  WITH (NOLOCK) ON mdbesloc.BBBEEStatusLevelOfContributorID = mbed.BBBEEStatusLevelOfContributorID
			left JOIN MDBBBEESectorCharter mdbesc  WITH (NOLOCK)ON mdbesc.SectorCharterID= mbed.SectorCharterID
			left JOIN MDBBBEESectorCharter mdbescb  WITH (NOLOCK) ON mdbescb.ParentSectorCharterID= mbed.SubSectorCharterID
			left JOIN MDBBBEEVerificationRegulator mdvebr  WITH (NOLOCK) ON mdvebr.BBBEEVerificationRegulatorID = mbed.BBBEEVerificationRegulatorID
			left JOIN MDBBBEEIRBARegisteredAuditors mdbeira  WITH (NOLOCK) ON mdbeira.IRBARegisteredAuditorID = mbed.IRBARegisteredAuditorID
			left JOIN MDBBBEESANASVerificationAgencies mdsva  WITH (NOLOCK) ON mdsva.SanasVerificationAgencyID = mbed.SANASAccreditedAgencyID
			left JOIN MDBBBEETotalAnnualTurnover mdbetat  WITH (NOLOCK) ON mdbetat.TotalAnnualTurnoverID = mbed.TotalAnnualTurnoverID		
			left join MDBBBEEValidationStatus mdvs on mdvs.MDBBBEEValidationStatusID=mbed.ValidationStatusID
				outer apply
						(
								select top 1 mic.* from [dbo].[MasterBBBEEDetails] mic 
								INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails mdic WITH (NOLOCK) 
								ON mdic.MasterBBBEEDetailsID = mic.MasterBBBEEDetailsID
								and  msi.MasterSupplierIdentificationID = mdic.MasterSupplierIdentificationID
								order by mic.EditDate desc
						) Mastermbed

	)bee		 
                    

GO
