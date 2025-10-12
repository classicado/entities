USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierDetailListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MasterSupplierDetail for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierDetailListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '')

    SELECT
         [MasterSupplierDetailID]
        ,[MasterSupplierIdentificationID]
        ,[SupplierClassificationID]
        ,[SupplierSubClassificationID]
        ,[GovernmentTypeID]
        ,[IDTypeID]
        ,[CountryOfOriginID]
        ,[BusinessStatusID]
		,[IndustryClassificationID]
        ,[LegalName]
        ,[TradingName]
		,[CIPCSuppliedTradingName]
        ,[SAIDNumber]
        ,[ForeignIDNumber]
        ,[ForeignPassportNumber]
        ,[WorkPermitNumber]
        ,[SACompanyNumber]
        ,[ForeignCompanyRegistrationNumber]
        ,[InternationalSecuritiesIdentificationNumber]
        ,[SATrustRegistrationNumber]
        ,[ForeignTrustRegistrationNumber]
        ,[AccountingOfficerInternalIdentificationNumber]
        ,[RegistrationDate]
        ,[CreatedUserID]
        ,[CreatedDate]
        ,[EditUserID]
        ,[EditDate]
    FROM
        [MasterSupplierDetail] WITH(NOLOCK)
    WHERE
        ([LegalName] LIKE '%' + @SearchValue + '%' )
    ORDER BY
        [LegalName];
END

GO
