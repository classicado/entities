USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-01
-- Description:	Get all supplier details by MasterSupplierIdentificationID
-- Usage:		EXEC [dbo].[GetMasterSupplierDetails] 1
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierDetails]
    @MasterSupplierIdentificationID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
		  A.[MasterSupplierIdentificationID]
		  ,A.[SupplierNumber]
		  ,A.[SupplierInactiveReason]
		  ,A.[IsAssociated]
		  ,A.[IsActive]
		  ,A.[SupplierInactiveDate]
		  ,B.[MasterSupplierDetailID]
		  ,B.[SupplierClassificationID]
		  ,B.[SupplierSubClassificationID]
		  ,B.[GovernmentTypeID]
		  ,B.[IDTypeID]
		  ,B.[CountryOfOriginID]
		  ,B.[BusinessStatusID]
		  ,B.[IndustryClassificationID]
		  ,B.[LegalName]
		  ,B.[TradingName]
		  ,B.[CIPCSuppliedTradingName]
		  ,B.[SAIDNumber]
		  ,B.[ForeignIDNumber]
		  ,B.[ForeignPassportNumber]
		  ,B.[WorkPermitNumber]
		  ,B.[SACompanyNumber]
		  ,B.[ForeignCompanyRegistrationNumber]
		  ,B.[InternationalSecuritiesIdentificationNumber]
		  ,B.[SATrustRegistrationNumber]
		  ,B.[ForeignTrustRegistrationNumber]
		  ,B.[AccountingOfficerInternalIdentificationNumber]
		  ,B.[NonProfitOrganisationNumber]
		  ,B.[RegistrationDate]
		  ,ISNULL(B.[TotalAnnualTurnoverID],0) AS TotalAnnualTurnoverID
		  ,C.[Name] AS TotalAnnualTurnover
		  ,B.[FinancialYearStartDate]
		  ,B.[CreatedUserID]
		  ,B.[CreatedDate]
		  ,B.[EditUserID]
		  ,B.[EditDate]
		  ,B.[LastValidationDate]
		  ,B.[IsListedOnStockExchange]
		  ,B.[IsOwnedByNaturalSAPerson]
		  ,B.OoSIDNumber
        FROM
			[dbo].[MasterSupplierIdentification] A WITH (NOLOCK)
			INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
			INNER JOIN [dbo].MDBBBEETotalAnnualTurnover C WITH (NOLOCK) ON ISNULL(B.[TotalAnnualTurnoverID],0) = C.TotalAnnualTurnoverID 
        WHERE
            A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
    END
GO
