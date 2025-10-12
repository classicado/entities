USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_SupplierIdentification_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
--exec GetBulkFileSubset_SupplierIdentification_XMLV3 'MAAA0000557'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_SupplierIdentification_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
 
       SELECT 
              msi.[SupplierNumber] [SupplierNumber]
              ,msi.[SupplierRegistrationSecurityNumber] [UniqueRegistrationReferenceNumber]
              ,CASE WHEN msi.[IsActive]= 0 THEN 'false' WHEN msi.[IsActive]= 1 THEN 'true' END AS  [IsActive]
              ,msi.[SupplierInactiveReason] [SupplierInactiveReason]
              ,msi.[SupplierInactiveDate] [SupplierInactiveDate]
			  ,mdstatus.Code [SupplierStateCode]  -- v2 2017-01-14
              ,CASE WHEN msi.[IsAssociated]= 0 THEN 'false' WHEN msi.[IsAssociated]= 1 THEN 'true' END AS [IsAssociated]
              ,mdsc.[Code] [SupplierTypeCode]
              --,mdsc.[Name] [SupplierTypeName] -- v2 2017-01-14
              ,mdssc.[Code] [SupplierSubTypeCode]
              --,mdssc.[Name] [SupplierSubTypeName] -- v2 2017-01-14
              ,mdgt.[Code] [GovernmentTypeCode]
              --,mdgt.[Name] [GovernmentTypeName] -- v2 2017-01-14
              --,MasterICSub.Code [IndustryClassificationCode] -- v2 2017-01-14
              --,MasterICSub.name [IndustryClassificationName] -- v2 2017-01-14
              ,mdc.[Code] [CountryOfOriginCode]
              --,mdc.[Name] [CountryOfOriginName] -- v2 2017-01-14
              ,ms.[LegalName] [LegalName]
              ,ms.[TradingName] [TradingName]
              ,mdit.[Code] [IDTypeCode]
              --,mdit.[Name] [IDTypeName] -- v2 2017-01-14
              ,ms.[SAIDNumber] [SAIDNumber]
              ,ms.[ForeignIDNumber] [ForeignIDNumber]
              ,ms.[ForeignPassportNumber] [ForeignPassportNumber]
              ,ms.[WorkPermitNumber] [WorkPermitNumber]
              ,ms.[SACompanyNumber] [SACompanyNumber]
              ,ms.[RegistrationDate] [RegistrationDate]
              ,ms.[ForeignCompanyRegistrationNumber] [ForeignCompanyRegistrationNumber]
              ,ms.[SATrustRegistrationNumber] [SATrustRegistrationNumber]
              ,ms.ForeignTrustRegistrationNumber  [ForeignTrustRegistrationNumber]
			  ,ms.NonProfitOrganisationNumber  [NonProfitOrganisationNumber] -- v2 2017-01-14
              ,'FuturePlaceHolder'  [OoSIDNumber] -- v2 2017-01-14
			  ,ms.[DateOperationsStarted]  [DateOperationsStarted]
              ,Case when msi.HaveBankAccount = 1 then 'true'  when msi.HaveBankAccount = 0 then 'false' end [HaveBankAccount]
              ,CASE WHEN ms.BusinessStatusID = 0 THEN '0'  ELSE mdbs.Code END [BusinessStatusCode]
              --,CASE WHEN ms.BusinessStatusID = 0 THEN  'No Status' ELSE mdbs.Name  END [BusinessStatusName],'id nr'  [OoSIDNumber] -- v2 2017-01-14
              ,ms.LastValidationDate  [BusinessStatusLastVerificationDate]
			  ,CASE WHEN ms.IsListedOnStockExchange= 0 THEN 'false' WHEN  ms.IsListedOnStockExchange= 1 THEN 'true' END AS [IsListedOnStockExchange] -- v2 2017-01-14
			  ,CASE WHEN ms.IsOwnedByNaturalSAPerson= 0 THEN 'false' WHEN  ms.IsOwnedByNaturalSAPerson= 1 THEN 'true' END AS [IsOwnedByNaturalSAPerson] -- v2 2017-01-14
				,MDTU.Code  AS [TotalAnnualTurnoverCode] -- v2 2017-01-14
				,ms.FinancialYearStartDate [FinancialYearStartDate] -- v2 2017-01-14
			  ,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
			  ,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
			  ,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
              ,msi.[CreatedDate] [CreatedDate]
              ,msi.[EditDate] [EditDate]
			  --fix
              ,(SELECT   mdsf.name AS [SupplierFlagType] 
                                  ,mdsf.[description] AS [SupplierFlagDescription] 
                                  ,Case when msf.Value  = 0 then 'false' when msf.Value  = 1 then 'true' END  AS [SupplierFlagValue] 
                                  ,msf.LastValidationDate AS [SupplierFlagLastVerificationDate]
								  ,(
									select (
											SELECT SUBSTRING((
												select 
												'; ' + msfd.Department AS [text()] 
												from MasterGovEmployeeDepartment msfd
												where 
													msfd.MasterSupplierFlagID=msf.MasterSupplierFlagID
																FOR XML PATH(''))
																, 3, 8000)
											)
									FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type 
									)
                     FROM MasterSupplierFlag msf
                     INNER JOIN  MDSubset  mdssf  ON msf.SubsetID = mdssf.SubsetID  AND msf.SubsetID = 1
                     INNER JOIN LinkMasterSupplierSupplierFlag lmssf ON lmssf.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID AND lmssf.MasterSupplierFlagID = msf.MasterSupplierFlagID
                     INNER JOIN MDSupplierFlag mdsf   ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID 
                FOR XML PATH('SupplierFlag'), ROOT ('SupplierFlags'), ELEMENTS XSINIL, type
              )   
       FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
       INNER JOIN [dbo].[MasterSupplierDetail] ms WITH (NOLOCK) ON ms.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
       INNER JOIN [dbo].[MDSupplierClassification] mdsc WITH (NOLOCK) ON mdsc.SupplierClassificationID = ms.SupplierClassificationID
       INNER JOIN [dbo].[MDSupplierSubClassification] mdssc WITH (NOLOCK) ON mdssc.SupplierSubClassificationID = ms.SupplierSubClassificationID
       INNER JOIN [dbo].[MDGovernmentType] mdgt WITH (NOLOCK) ON mdgt.GovernmentTypeID = ms.GovernmentTypeID
 
	   	    outer apply
                           (
                                  select top 1 * from [dbo].[MasterIndustryClassification] mic 
								 INNER JOIN [dbo].[MDIndustryClassification] mdic WITH (NOLOCK) 
								 ON mdic.IndustryClassificationID = mic.MDIndustryClassificationID
								 and  msi.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
                                  and mic.CoreIndustryIndicator = 1 
                                  order by mic.PercentageRanking desc
                           ) MasterICSub
	 
	   INNER JOIN [dbo].[MDCountry] mdc WITH (NOLOCK) ON mdc.CountryID = ms.CountryOfOriginID
       INNER JOIN [dbo].[MDIDType] mdit WITH (NOLOCK) ON mdit.IDTypeID = ms.IDTypeID
       LEFT JOIN [dbo].[MDBusinessStatus] mdbs WITH (NOLOCK) ON mdbs.BusinessStatusID = ms.BusinessStatusID 
	   LEFT JOIN dbo.MDSupplierState mdstatus WITH (NOLOCK) ON mdstatus.SupplierStateID=msi.SupplierStateID 
	   LEFT JOIN DBO.MDBBBEETotalAnnualTurnover MDTU ON MDTU.TotalAnnualTurnoverID=MS.TotalAnnualTurnoverID 
       WHERE msi.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
       FOR XML PATH('SupplierIdentification'),  ELEMENTS XSINIL, TYPE
    
 ) as COL_XML
 
END

GO
