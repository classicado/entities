USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[KnowSystemRequirementsBBBEE]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get To know the BBBEE System Requirements
-- =======================================================================

CREATE PROCEDURE [dbo].[KnowSystemRequirementsBBBEE]

AS
BEGIN
	SET NOCOUNT ON;

			IF OBJECT_ID('tempdb..#Temp') IS NOT NULL
			DROP TABLE #Temp;


SELECT srb.[SystemRequirementsBBBEEID]
      ,mdet.name AS [EnterpriseClassification]
      ,srb.[EnterpriseClassificationID]
      ,srb.[SpecialisedEntity]
      ,mdsc.name AS [SectorCharter]
      ,srb.[SectorCharterID]
      ,srb.[FinancialYearEndPrior1May2015]
      ,srb.[NewCode]
      ,srb.[AnnualTurnoverMin]
      ,srb.[AnnualTurnoverMax]
      ,srb.[ValueAddedEnterprise]
      ,srb.[EmpoweringSupplier]
      ,srb.[CIPCAffidavit]
      ,srb.[CommissionerOfOathsSwornAffidavit]
      ,srb.[AccountingOfficer]
      ,srb.[RegisteredAuditor]
      ,srb.[IRBARegisteredAuditor]
      ,srb.[VerificationAgencyAccreditedBySANAS]
      ,srb.[SectorCharterRevised]
      ,srb.[CertificateIssueDatePriorToRevisedDate]
      ,srb.[SectorCharterRepealed]
      ,srb.[CertificateIssueDatePriorToRepealedDate]
      ,srb.[ScoredAsQSE]
      ,srb.[ScoredAsGeneric]
      ,srb.[Ownership]
      ,srb.[ManagementControl]
      ,srb.[EmploymentEquity]
      ,srb.[PreferentialProcurement]
      ,srb.[SocioEconomicDevelopment]
      ,srb.[EnterpriseDevelopment]
      ,srb.[SkillsDevelopment]
      ,srb.[EnterpriseAndSupplierDevelopment]
      ,srb.[Level1]
      ,'This is Not Applicable' AS [Level1RecognitionTypeName]
      ,srb.[Level1RecognitionType]
      ,srb.[Level1Min]
      ,srb.[Level1Max]
      ,srb.[Level2]
      ,'This is Not Applicable'   AS [Level2RecognitionTypeName]
      ,srb.[Level2RecognitionType]
      ,srb.[Level2Min]
      ,srb.[Level2Max]
      ,srb.[Level3]
      ,'This is Not Applicable' AS [Level3RecognitionTypeName]
      ,srb.[Level3RecognitionType]
      ,srb.[Level3Min]
      ,srb.[Level3Max]
      ,srb.[Level4]
      ,'This is Not Applicable' AS [Level4RecognitionTypeName]
      ,srb.[Level4RecognitionType]
      ,srb.[Level4Min]
      ,srb.[Level4Max]
      ,srb.[Level5]
      ,'This is Not Applicable' AS [Level5RecognitionTypeName]
      ,srb.[Level5RecognitionType]
      ,srb.[Level5Min]
      ,srb.[Level5Max]
      ,srb.[Level6]
      ,srb.[Level6Min]
      ,srb.[Level6Max]
      ,srb.[Level7]
      ,srb.[Level7Min]
      ,srb.[Level7Max]
      ,srb.[Level8]
      ,srb.[Level8Min]
      ,srb.[Level8Max]
      ,srb.[NonCompliant]
      ,srb.[NonCompliantMin]
      ,srb.[NonCompliantMax]
 INTO #Temp
  FROM [SystemRequirementsBBBEE] srb  WITH (NOLOCK)
  INNER JOIN [dbo].[MDBBBEEEnterpriseType] mdet  WITH (NOLOCK) ON mdet.[EnterpriseTypeID] = srb.[EnterpriseClassificationID]
  INNER JOIN [dbo].[MDBBBEESectorCharter] mdsc   WITH (NOLOCK) ON mdsc.SectorCharterID = srb.SectorCharterID


   UPDATE a SET a.[Level1RecognitionTypeName] = mdlrt.name FROM #Temp a WITH (NOLOCK) INNER JOIN [MDBBBEELeveOfRecognitionType] mdlrt   WITH (NOLOCK) ON mdlrt.[BBBEELeveOfRecognitionTypeID] = a.Level1RecognitionType
   UPDATE a SET a.[Level2RecognitionTypeName] = mdlrt.name FROM #Temp a WITH (NOLOCK) INNER JOIN [MDBBBEELeveOfRecognitionType] mdlrt   WITH (NOLOCK) ON mdlrt.[BBBEELeveOfRecognitionTypeID] = a.Level2RecognitionType
   UPDATE a SET a.[Level3RecognitionTypeName] = mdlrt.name FROM #Temp a WITH (NOLOCK) INNER JOIN [MDBBBEELeveOfRecognitionType] mdlrt   WITH (NOLOCK) ON mdlrt.[BBBEELeveOfRecognitionTypeID] = a.Level3RecognitionType
   UPDATE a SET a.[Level4RecognitionTypeName] = mdlrt.name FROM #Temp a WITH (NOLOCK) INNER JOIN [MDBBBEELeveOfRecognitionType] mdlrt   WITH (NOLOCK) ON mdlrt.[BBBEELeveOfRecognitionTypeID] = a.Level4RecognitionType
   UPDATE a SET a.[Level5RecognitionTypeName] = mdlrt.name FROM #Temp a WITH (NOLOCK) INNER JOIN [MDBBBEELeveOfRecognitionType] mdlrt   WITH (NOLOCK) ON mdlrt.[BBBEELeveOfRecognitionTypeID] = a.Level5RecognitionType

   Select 
	   [SystemRequirementsBBBEEID]
      ,[EnterpriseClassification]
      --,[EnterpriseClassificationID]
      ,[SpecialisedEntity]
      ,[SectorCharter]
      --,[SectorCharterID]
      ,[FinancialYearEndPrior1May2015]
      ,[NewCode]
      ,[AnnualTurnoverMin]
      ,[AnnualTurnoverMax]
      ,[ValueAddedEnterprise]
      ,[EmpoweringSupplier]
      ,[CIPCAffidavit]
      ,[CommissionerOfOathsSwornAffidavit]
      ,[AccountingOfficer]
      ,[RegisteredAuditor]
      ,[IRBARegisteredAuditor]
      ,[VerificationAgencyAccreditedBySANAS]
      ,[SectorCharterRevised]
      ,[CertificateIssueDatePriorToRevisedDate]
      ,[SectorCharterRepealed]
      ,[CertificateIssueDatePriorToRepealedDate]
      ,[ScoredAsQSE]
      ,[ScoredAsGeneric]
      ,[Ownership]
      ,[ManagementControl]
      ,[EmploymentEquity]
      ,[PreferentialProcurement]
      ,[SocioEconomicDevelopment]
      ,[EnterpriseDevelopment]
      ,[SkillsDevelopment]
      ,[EnterpriseAndSupplierDevelopment]
      ,[Level1]
      ,CASE WHEN  [Level1RecognitionTypeName] = 'This is Not Applicable' THEN NULL ELSE [Level1RecognitionTypeName] END AS [Level1RecognitionTypeName] 
      ,[Level1Min]
      ,[Level1Max]
      ,[Level2]
      ,CASE WHEN  [Level2RecognitionTypeName] = 'This is Not Applicable' THEN NULL ELSE [Level2RecognitionTypeName] END AS [Level2RecognitionTypeName]
      ,[Level2Min]
      ,[Level2Max]
      ,[Level3]
      ,CASE WHEN  [Level3RecognitionTypeName] = 'This is Not Applicable' THEN NULL ELSE [Level3RecognitionTypeName] END AS [Level3RecognitionTypeName]
      ,[Level3Min]
      ,[Level3Max]
      ,[Level4]
      ,CASE WHEN  [Level4RecognitionTypeName] = 'This is Not Applicable' THEN NULL ELSE [Level4RecognitionTypeName] END AS [Level4RecognitionTypeName]
      ,[Level4Min]
      ,[Level4Max]
      ,[Level5]
      ,CASE WHEN  [Level5RecognitionTypeName] = 'This is Not Applicable' THEN NULL ELSE [Level5RecognitionTypeName] END AS [Level5RecognitionTypeName]
      ,[Level5Min]
      ,[Level5Max]
      ,[Level6]
      ,[Level6Min]
      ,[Level6Max]
      ,[Level7]
      ,[Level7Min]
      ,[Level7Max]
      ,[Level8]
      ,[Level8Min]
      ,[Level8Max]
      ,[NonCompliant]
      ,[NonCompliantMin]
      ,[NonCompliantMax]
	  FROM #Temp 
	  ORDER BY [SystemRequirementsBBBEEID]

 			IF OBJECT_ID('tempdb..#Temp') IS NOT NULL
			DROP TABLE #Temp;
END
GO
