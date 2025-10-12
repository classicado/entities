USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[DetermineSupplierIdNumber]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date, ,>
-- Description: Determine the dentification number of a given supplier, similar function exists in code, see: CentralSupplierDatabase.Business.Supplier.SupplierRequest.DetermineIdNumber
-- =============================================
CREATE FUNCTION [dbo].[DetermineSupplierIdNumber]
(
	@idTypeId Int,
	@companyRegNumber Varchar(500),
	@saIdNumber Varchar(500),
	@foreignIdNumber Varchar(500),
	@foreignPassportNumber Varchar(500),
	@foreignTrustRegistrationNumber Varchar(500),
	@saTrustRegistrationNumber Varchar(500),
	@foreignCompanyRegistrationNumber Varchar(500),
	@WorkPermitNumber Varchar(500),
	@nonProfitOrganisationNumber Varchar(500),
	@oosIDNumber Varchar(500)
)
RETURNS Varchar(500)
AS
BEGIN
	-- Declare the return variable here
	DECLARE @SupplierIdentifier Varchar(500) = ''

	SET @SupplierIdentifier = (
	
		SELECT CASE
			WHEN @idTypeId = 1 THEN @saIdNumber
			WHEN @idTypeId = 2 THEN @foreignIdNumber
			WHEN @idTypeId = 3 THEN @foreignPassportNumber
			WHEN @idTypeId = 8 THEN @foreignTrustRegistrationNumber
			WHEN @idTypeId = 4 THEN @companyRegNumber
			WHEN @idTypeId = 7 THEN @saTrustRegistrationNumber
			WHEN @idTypeId = 5 THEN @foreignCompanyRegistrationNumber
			WHEN @idTypeId = 9 THEN @WorkPermitNumber
			WHEN @idTypeId = 11 THEN @nonProfitOrganisationNumber
			WHEN @idTypeId = 12 THEN @oosIDNumber
			ELSE ''
		END
	)

	-- Return the result of the function
	RETURN @SupplierIdentifier

END
GO
