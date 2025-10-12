USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateRequestAddress]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[UpdateRequestAddress]
     @RequestAddressID INT
    ,@AddressTypeID INT
    ,@IsPreferred BIT
	,@IsActive BIT
    ,@AddressLine1 VARCHAR(50)
    ,@AddressLine2 VARCHAR(250)
    ,@SuburbID INT
    ,@WardID INT
    ,@ProvinceID INT
    ,@MunicipalityID INT
    ,@CityID INT
    ,@PostalCode VARCHAR(4)
    ,@CountryID INT
    ,@SameAsPostal BIT
    ,@SameAsDelivery BIT
    ,@SameAsPhysical BIT
    ,@SameAsPayment BIT
    ,@EditUserID INT
    ,@EditDate DATETIME
    ,@HasPreferred BIT
    ,@ReqSupplierID INT
    ,@DistrictID INT
    ,@MasterSupplierID INT
	,@SubmitDate DATETIME = null
AS
BEGIN
    SET NOCOUNT ON;

	----Remove all other preferred address checks if user selected this one to be preferred.
    IF (@IsPreferred = 1)
        BEGIN
            UPDATE
                R
            SET
                [IsPreferred] = 0
            FROM
                [dbo].[RequestAddress] R WITH (NOLOCK)
				 INNER JOIN [dbo].[LinkRequestSupplierAddress] LRSA  WITH (NOLOCK)ON LRSA.[RequestAddressID] = R.[RequestAddressID]
			WHERE
				LRSA.[RequestSupplierIdentificationID] = @ReqSupplierID
				and R.RequestAddressID <> @RequestAddressID
		END
		ELSE IF (@HasPreferred = 0 AND @IsPreferred = 0)
        BEGIN
            SET @IsPreferred = 1;
        END

 --          
    UPDATE
        [dbo].[RequestAddress]
    SET
         [AddressTypeID] = @AddressTypeID
        ,[IsPreferred] = @IsPreferred
		,[IsActive] = @IsActive
        ,[AddressLine1] = @AddressLine1
        ,[AddressLine2] = @AddressLine2
        ,[SuburbID] = @SuburbID
        ,[WardID] = @WardID
        ,[ProvinceID] = @ProvinceID
        ,[MunicipalityID] = @MunicipalityID
        ,[City] = @CityID
        ,[PostalCode] = @PostalCode
        ,[CountryID] = @CountryID
        ,[SameAsPostal] = @SameAsPostal
        ,[SameAsDelivery] = @SameAsDelivery
        ,[SameAsPhysical] = @SameAsPhysical
        ,[SameAsPayment] = @SameAsPayment
        ,[EditUserID] = @EditUserID
        ,[EditDate] = @EditDate
        ,[DistrictID] = @DistrictID
		,[SubmitDate] = @SubmitDate
    WHERE
        [RequestAddressID] = @RequestAddressID;
END
GO
