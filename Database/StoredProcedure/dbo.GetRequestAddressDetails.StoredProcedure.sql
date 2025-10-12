USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestAddressDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestAddress
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestAddressDetails]
(
	@RequestAddressID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestAddressID,
        AddressTypeID,
        IsPreferred,
        AddressLine1,
        AddressLine2,
        SuburbID,
        ProvinceID,
        MunicipalityID,
		DistrictID,
        City [CityID],
        PostalCode [PostalCodeID],
        CountryID,
        SameAsPostal,
        SameAsDelivery,
        SameAsPhysical,
        SameAsPayment,
        CreatedUserID,
        CreatedDate,
        EditUserID,
        EditDate,
		ISNULL([SubmitDate], '1900/01/01') [SubmitDate]        
	FROM
        RequestAddress WITH(NOLOCK)
	WHERE
		RequestAddressID = @RequestAddressID
END

GO
