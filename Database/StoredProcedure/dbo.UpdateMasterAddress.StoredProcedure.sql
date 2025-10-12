USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateMasterAddress]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date:
-- Description:	Inserts a MasterAddress
-- =============================================
CREATE PROCEDURE [dbo].[UpdateMasterAddress]
(
    @MasterAddressID int,
    @AddressTypeID int,
    @CountryID int,
    @ProvinceID int,
    @MunicipalityID int,
    @SuburbID int,
    @SameAsPostal bit,
    @SameAsDelivery bit,
    @SameAsPhysical bit,
    @SameAsPayment bit,
    @IsPreferred bit,
    @IsActive bit,
    @AddressLine1 varchar(50),
    @AddressLine2 varchar(250),
    @AddressSource varchar(250),
    @PostalCode varchar(4),
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @CityID int,
    @WardID int,
	@DistrictID int
)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @MasterSupplierIdentificationID INT

	SELECT TOP 1 
		@MasterSupplierIdentificationID = lsa.MasterSupplierID
	FROM 
		LinkMasterSupplierAddress lsa WITH (NOLOCK)
	WHERE 
		lsa.MasterAddressID = @MasterAddressID

	IF (@IsPreferred = 1)
    BEGIN
		UPDATE
			R
		SET
			[IsPreferred] = 0 
		FROM 
			[dbo].[MasterAddress] R WITH (NOLOCK)
			INNER JOIN [dbo].[LinkMasterSupplierAddress] LRSA WITH (NOLOCK) ON LRSA.[MasterAddressID] = R.[MasterAddressID]
		WHERE
			LRSA.[MasterSupplierID] = @MasterSupplierIdentificationID
	END


UPDATE [dbo].[MasterAddress]
SET
    [AddressTypeID] = @AddressTypeID,
    [CountryID] = @CountryID,
    [ProvinceID] = @ProvinceID,
    [MunicipalityID] = @MunicipalityID,
    [SuburbID] = @SuburbID,
    [SameAsPostal] = @SameAsPostal,
    [SameAsDelivery] = @SameAsDelivery,
    [SameAsPhysical] = @SameAsPhysical,
    [SameAsPayment] = @SameAsPayment,
    [IsPreferred] = @IsPreferred,
    [IsActive] = @IsActive,
    [AddressLine1] = @AddressLine1,
    [AddressLine2] = @AddressLine2,
    AddressSource = @AddressSource,
    [PostalCode] = @PostalCode,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate,
    [CityID] = @CityID,
    [WardID] = @WardID,
	[DistrictID] = @DistrictID
    
WHERE
    MasterAddressID = @MasterAddressID
END
GO
