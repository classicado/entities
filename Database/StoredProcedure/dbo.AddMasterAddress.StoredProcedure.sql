USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddMasterAddress]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date:
-- Description:	Inserts a MasterAddress
-- =============================================
CREATE   PROCEDURE [dbo].[AddMasterAddress]
(
	@MasterSupplierIdentificationID int,
    @MasterAddressID int,
    @AddressSource VARCHAR(250) NULL,
    @AddressTypeID int,
    @CountryID int,
    @ProvinceID int,
    @MunicipalityID int,
    @SuburbID int,
    @SameAsPostal bit,
    @SameAsDelivery bit,
    @SameAsPayment bit,
    @SameAsPhysical bit,
    @IsPreferred bit,
    @IsActive bit,
    @AddressLine1 varchar(50),
    @AddressLine2 varchar(250),
    @PostalCode varchar(4),
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @CityID int,
    @WardID int,
	@DistrictID int,
	@ResquestAddressId int null,
    @MasterAddressIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

	
IF (@IsPreferred = 1)
    BEGIN

		UPDATE
			R
		SET
			[IsPreferred] = 0 
		FROM 
			[dbo].[MasterAddress] R  WITH (NOLOCK)
			INNER JOIN [dbo].[LinkMasterSupplierAddress] LRSA  WITH (NOLOCK) ON LRSA.[MasterAddressID] = R.[MasterAddressID]
		WHERE
			LRSA.[MasterSupplierID] = @MasterSupplierIdentificationID
	END

INSERT INTO [dbo].[MasterAddress]
(
    [AddressTypeID],
    [CountryID],
    [ProvinceID],
    [MunicipalityID],
    [SuburbID],
    [SameAsDelivery],
    [SameAsPayment],
    [SameAsPhysical],
    [SameAsPostal],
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
	[DistrictID],
    AddressSource
    
)
VALUES
(
    @AddressTypeID,
    @CountryID,
    @ProvinceID,
    @MunicipalityID,
    @SuburbID,
    @SameAsDelivery,
    @SameAsPayment,
    @SameAsPhysical,
    @SameAsPostal,
    @IsPreferred,
    @IsActive,
    @AddressLine1,
    @AddressLine2,
    @PostalCode,
    @CreatedUserID,
    @CreatedDate,
    @EditUserID,
    @EditDate,
    @CityID,
    @WardID,
	@DistrictID,
    @AddressSource
    
)

SET @MasterAddressIDOut = SCOPE_IDENTITY()

--Update RequestAddressId to be the same as MasterAddressId
Update RequestAddress
set MasterAddressID = @MasterAddressIDOut
where RequestAddressID = @ResquestAddressId

END
GO
