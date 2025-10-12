USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterAddressDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MasterAddress
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterAddressDetails]
(
    @MasterAddressID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [MasterAddressID],
        [AddressTypeID],
        [CountryID],
        [ProvinceID],
        [MunicipalityID],
		[DistrictID],
        [SuburbID],
        [SameAsPostal],
        [SameAsDelivery],
        [SameAsPhysical],
        [SameAsPayment],
        [IsPreferred],
        [IsActive],
        [AddressLine1],
        [AddressLine2],
        [PostalCode],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
        [CityID],
        [WardID],
        AddressSource
        
	FROM
        [MasterAddress] WITH(NOLOCK)
	WHERE
		MasterAddressID = @MasterAddressID
        
END
GO
