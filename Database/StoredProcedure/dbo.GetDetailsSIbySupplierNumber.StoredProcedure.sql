USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetDetailsSIbySupplierNumber]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date: 2015-10-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [GetDetailsSIbySupplierNumber] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[GetDetailsSIbySupplierNumber]
    @MasterSupplierNumber VARCHAR(11)
AS
    BEGIN
        SET NOCOUNT ON;
			SET Transaction Isolation Level Read Uncommitted;

        SELECT
			A.MasterSupplierIdentificationID
		   ,A.[SupplierRegistrationSecurityNumber] 'UniqueRegistrationReferenceNumber'
           ,A.[SupplierNumber]
           ,A.[SupplierInactiveReason]
		   ,A.SupplierInactiveDate
           ,A.[IsAssociated]
           ,A.[IsActive]
		   ,SC.[SupplierClassificationID]
           ,SC.Code[SupplierTypeCode]
		   ,SC.Name[SupplierTypeName]
		   ,SSC.[SupplierSubClassificationID]
           ,SSC.Code[SupplierSubTypeCode]
		   ,SSC.Name[SupplierSubTypeName]
		   ,C.[GovernmentTypeID]
           ,GT.Code[GovernmentTypeCode]
		   ,GT.Name[GovernmentTypeName]
		   ,C.[IDTypeID]
           ,IDT.Code[IDTypeCode]
		   ,IDT.Name[IDTypeName]
           ,CT.Code[CountryOfOriginCode]
		   ,CT.Name[CountryOfOriginName]
           ,BS.Code[BusinessStatusCode]
		   ,BS.Name[BusinessStatusName]
		   ,IC.Code[IndustryClassificationCode]
		   ,IC.Name[IndustryClassificationName]
           ,C.[LegalName]
           ,C.[TradingName]
           ,C.[SAIDNumber]
		   ,C.[OoSIDNumber]
		   ,C.[NonProfitOrganisationNumber]
           ,C.[ForeignIDNumber]
           ,C.[ForeignPassportNumber]
           ,C.[WorkPermitNumber]
           ,C.[SACompanyNumber]
           ,C.[ForeignCompanyRegistrationNumber]
           ,C.[InternationalSecuritiesIdentificationNumber]
           ,C.[SATrustRegistrationNumber]
           ,C.[ForeignTrustRegistrationNumber]
           ,C.[AccountingOfficerInternalIdentificationNumber]
           ,C.[RegistrationDate]
           ,C.[CreatedDate]
           ,C.[EditDate]
		   ,C.[LastValidationDate]
		   ,A.[HaveBankAccount]
         FROM
            [dbo].[MasterSupplierIdentification] A WITH ( NOLOCK )
        INNER JOIN [dbo].[LinkMasterSupplierIdentification] B WITH ( NOLOCK ) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
        INNER JOIN [dbo].[MasterSupplierDetail] C WITH ( NOLOCK ) ON C.[MasterSupplierDetailID] = B.[MasterSupplierDetailID]
		INNER JOIN [dbo].[MasterIndustryClassification] mic on A.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
		INNER JOIN [dbo].[MDIndustryClassification] IC WITH (NOLOCK) ON IC.IndustryClassificationID = mic.MDIndustryClassificationID and mic.CoreIndustryIndicator = 1
		LEFT JOIN MDSupplierClassification SC WITH (NOLOCK) ON C.SupplierClassificationID = SC.SupplierClassificationID
		LEFT JOIN MDSupplierSubClassification SSC WITH (NOLOCK) ON C.SupplierSubClassificationID = SSC.SupplierSubClassificationID
		LEFT JOIN MDGovernmentType GT WITH (NOLOCK) ON C.GovernmentTypeID = GT.GovernmentTypeID
		LEFT JOIN MDIDType IDT WITH (NOLOCK) ON  C.IDTypeID = IDT.IDTypeID
		LEFT JOIN MDCountry CT WITH (NOLOCK) ON  C.CountryOfOriginID = CT.CountryID
		LEFT JOIN MDBusinessStatus BS WITH (NOLOCK) ON  C.BusinessStatusID = BS.BusinessStatusID
		
        WHERE
            A.SupplierNumber = @MasterSupplierNumber;
    END
GO
