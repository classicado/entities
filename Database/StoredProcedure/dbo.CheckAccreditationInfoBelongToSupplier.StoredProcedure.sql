USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckAccreditationInfoBelongToSupplier]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-28
-- Description:	Check if accreditation details provided belong to the supplier. 
-- ContractorRegistrationNumber from CIDB must match company reg number as per supplier type.  
--[CheckAccreditationInfoBelongToSupplier] 248,102, '2012/116053/07' 
-- =============================================
CREATE PROCEDURE [dbo].[CheckAccreditationInfoBelongToSupplier] 
	-- Add the parameters for the stored procedure here
	@RequestSupplierIdentificationID INT,
	@MasterSupplierIdentificationID INT,
	@ContractorRegistrationNumber VARCHAR(50),
	@SupplierRegistrationNumberOut VARCHAR(50) OUTPUT ,
	@ContractorRegNoMatchOut BIT OUTPUT
AS
BEGIN

	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	SET @ContractorRegNoMatchOut = 0

    -- Insert statements for procedure here
	IF (@RequestSupplierIdentificationID > 0 OR @MasterSupplierIdentificationID > 0)
	BEGIN
			SELECT  TOP 1
				@SupplierRegistrationNumberOut = (CASE WHEN t.Code='001' THEN 
												rsd.SAIDNumber
												WHEN t.Code='002' THEN 
												rsd.ForeignIDNumber
												WHEN t.Code='003' THEN 
												rsd.ForeignPassportNumber
												WHEN t.Code='004' THEN 
												rsd.SACompanyNumber
												WHEN  t.Code='005' THEN 
												rsd.ForeignCompanyRegistrationNumber
												WHEN t.Code='006' THEN 
												rsd.InternationalSecuritiesIdentificationNumber
												WHEN t.Code='007' THEN 
												rsd.SATrustRegistrationNumber
												WHEN t.Code='008' THEN 
												rsd.ForeignTrustRegistrationNumber
												WHEN t.Code='009' THEN 
												rsd.WorkPermitNumber
												WHEN t.Code='010' THEN 
												rsd.AccountingOfficerInternalIdentificationNumber
												WHEN t.Code='011' THEN 
												rsd.NonProfitOrganisationNumber
												ELSE
												'None'
												END) 
			FROM 
				RequestSupplierIdentification rsi WITH (NOLOCK)  
				INNER JOIN RequestSupplierDetail rsd WITH (NOLOCK) ON rsi.RequestSupplierIdentificationID = rsd.RequestSupplierIdentificationID 
				INNER JOIN MDIDType t WITH (NOLOCK) ON rsd.IDTypeID = t.IDTypeID 
			WHERE
				rsi.RequestSupplierIdentificationID = @RequestSupplierIdentificationID



			IF @SupplierRegistrationNumberOut IS NULL
			BEGIN 
					SELECT  TOP 1
							@SupplierRegistrationNumberOut = (CASE WHEN t.Code='001' THEN 
															msd.SAIDNumber
															WHEN t.Code='002' THEN 
															msd.ForeignIDNumber
															WHEN t.Code='003' THEN 
															msd.ForeignPassportNumber
															WHEN t.Code='004' THEN 
															msd.SACompanyNumber
															WHEN  t.Code='005' THEN 
															msd.ForeignCompanyRegistrationNumber
															WHEN t.Code='006' THEN 
															msd.InternationalSecuritiesIdentificationNumber
															WHEN t.Code='007' THEN 
															msd.SATrustRegistrationNumber
															WHEN t.Code='008' THEN 
															msd.ForeignTrustRegistrationNumber
															WHEN t.Code='009' THEN 
															msd.WorkPermitNumber
															WHEN t.Code='010' THEN 
															msd.AccountingOfficerInternalIdentificationNumber
															WHEN t.Code='011' THEN 
															msd.NonProfitOrganisationNumber
															ELSE
															'None'
															END) 
					FROM 
						MasterSupplierIdentification msi WITH (NOLOCK) 
						INNER JOIN MasterSupplierDetail msd WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID 
						INNER JOIN MDIDType t WITH (NOLOCK) ON msd.IDTypeID = t.IDTypeID 
					WHERE
						msi.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
				END
			END

			SET @ContractorRegNoMatchOut = IIF (@ContractorRegistrationNumber = @SupplierRegistrationNumberOut, 1,0)

	END

GO
