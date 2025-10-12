USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemRequirementsIndicator]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-01
-- Description:	Get the Requirements Indicator data (Type of Config data)
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemRequirementsIndicator]
    @SupplierClassificationID INT = 0
   ,@SupplierSubClassificationID INT = 0
   ,@GovernmentTypeID INT = 0
AS
BEGIN
    SET NOCOUNT ON;
	
    SELECT
         B.[SystemRequirementsIndicatorID]
        ,B.[SAIDNumber]
        ,B.[ForeignIDNumber]
        ,B.[ForeignPassportNumber]
        ,B.[WorkPermitNumber]
        ,B.[SACompanyOrCCRegNumber]
        ,B.[ForeignCompanyRegNumber]
        ,B.[SATrustRegNumber]
        ,B.[ForeignTrustRegNumber]
        ,B.[InternalIdentificationNumber]
        ,B.[PAYE]
        ,B.[VATNumber]
        ,B.[IncomeTaxRefNumber]
		,B.[TaxPinNumber]
        ,COALESCE(B.[CIPCSuffix], '') [CIPCSuffix]
        ,B.[IsActive]
        ,B.[InternationalSecuritiesIdentificationNumber]
        ,B.[LinkIndicatorID]
        ,COALESCE(B.[CountryID],0) [CountryID]
        ,B.[IDTypeID]
		,B.OoSIDNumber
    FROM
        [dbo].[LinkIndicator] A WITH(NOLOCK)
    INNER JOIN [dbo].[SystemRequirementsIndicator] B WITH(NOLOCK) ON B.[LinkIndicatorID] = A.[LinkIndicatorID]
    WHERE
        A.[SupplierClassificationID] = @SupplierClassificationID 
        AND A.[SupplierSubClassificationID] = @SupplierSubClassificationID 
        AND A.[GovernmentTypeID] = @GovernmentTypeID
		AND A.[IsActive] = 1;
END

GO
