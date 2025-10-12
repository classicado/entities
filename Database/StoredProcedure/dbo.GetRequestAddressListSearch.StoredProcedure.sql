USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestAddressListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestAddress for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestAddressListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        RequestAddressID,
		AddressTypeID,
        IsPreferred,
        AddressLine1,
        AddressLine2,
        SuburbID,
        ProvinceID,
        MunicipalityID,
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
        EditDate
        
	FROM
        RequestAddress WITH(NOLOCK)
	WHERE
		(
			SuburbID Like '%' + @SearchValue + '%'
		)
	ORDER BY
		SuburbID
END

GO
