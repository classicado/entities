USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckRequiredIDFields]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date: 2015/07/10
-- Description:	Checks which fields are required for entry
-- =============================================
CREATE PROCEDURE [dbo].[CheckRequiredIDFields]
(	
	@SupplierType Int,
	@SupplierSubType Int,
	@SupplierGovType Int,
	@SupplierIDType int
)
AS
BEGIN
	SET NOCOUNT ON;

         SELECT DISTINCT
                SI.SAIDNumber,
                SI.ForeignIDNumber,
                SI.ForeignPassportNumber,
                SI.SACompanyOrCCRegNumber,
                SI.ForeignCompanyRegNumber,
                SI.SATrustRegNumber,
                SI.ForeignTrustRegNumber,
                SI.InternalIdentificationNumber,
                SI.InternationalSecuritiesIdentificationNumber,
                SI.WorkPermitNumber,
                SI.NonProfitOrganisationNumber,
                SI.IsListedOnStockExchange,
                SI.IsOwnedByNaturalSAPerson,
				SI.OoSIDNumber
         FROM SystemRequirementsIndicator SI WITH (NOLOCK)
              INNER JOIN LinkIndicator LI WITH (NOLOCK) ON li.LinkIndicatorID = si.LinkIndicatorID
         WHERE LI.SupplierClassificationID = @SupplierType
               AND LI.SupplierSubClassificationID = @SupplierSubType
               AND LI.GovernmentTypeID = @SupplierGovType
               AND SI.IDTypeID = @SupplierIDType
               AND SI.IsActive = 1;
	
END


GO
