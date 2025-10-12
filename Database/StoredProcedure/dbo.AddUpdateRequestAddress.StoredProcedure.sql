USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestAddress]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date: 2015/07/01
-- Description:	Inserts  a RequestAddress
-- =============================================
CREATE   PROCEDURE [dbo].[AddUpdateRequestAddress]
     @RequestAddressID INT,@HasPreferred BIT,@AddressTypeID INT,@IsPreferred BIT,@AddressLine1 VARCHAR(50),@AddressLine2 VARCHAR(250),@SuburbID INT,@WardID INT,@ProvinceID INT,@MunicipalityID INT,@CityID INT,@PostalCode VARCHAR(4),@CountryID INT,@SameAsPostal BIT,@SameAsDelivery BIT,@SameAsPhysical BIT,@SameAsPayment BIT,@CreatedUserID INT,@CreatedDate DATETIME,@EditUserID INT,@EditDate DATETIME,@MasterAddressID INT,@MasterSupplierID INT,@ReqSupplierID INT,@DistrictID INT,@RequestAddressIDOut INT OUTPUT,@SubmitDate DATETIME = null,

     @IsActive BIT ,
@RequestDetailID INT,
@AddressSource VARCHAR(250)  
AS
BEGIN
    SET NOCOUNT ON;
	--Remove all other preferred address checks if user selected this one to be preferred.

	IF (@IsPreferred = 1)
		BEGIN
			UPDATE R SET [IsPreferred] = 0
			FROM [dbo].[RequestAddress] R WITH (NOLOCK)
				INNER JOIN [dbo].[LinkRequestSupplierAddress] LRSA WITH (NOLOCK) ON LRSA.[RequestAddressID] = R.[RequestAddressID]
			WHERE LRSA.[RequestSupplierIdentificationID] = @ReqSupplierID
		END
	ELSE IF  @HasPreferred = 0 AND @IsPreferred = 0
		BEGIN
			SET @IsPreferred = 1
		END

    INSERT INTO [dbo].[RequestAddress]
		([AddressTypeID],[IsPreferred],[AddressLine1],[AddressLine2],[SuburbID],[WardID],[ProvinceID],[MunicipalityID],[DistrictID],[City],[PostalCode],[CountryID],[SameAsPostal],[SameAsDelivery],[SameAsPhysical],[SameAsPayment],[CreatedUserID],[CreatedDate],[EditUserID],[EditDate],[MasterAddressID],[SubmitDate], IsActive , AddressSource)
    VALUES
		(@AddressTypeID,@IsPreferred,@AddressLine1,@AddressLine2,@SuburbID,@WardID,@ProvinceID,@MunicipalityID,@DistrictID,@CityID,@PostalCode,@CountryID,@SameAsPostal,@SameAsDelivery,@SameAsPhysical,@SameAsPayment,@CreatedUserID,@CreatedDate,@EditUserID,@EditDate,@MasterAddressID,@SubmitDate, 

			@IsActive, 
 
			(
			CASE 
				WHEN @AddressSource = '' OR @AddressSource is null  
			    THEN 'CSD'
			    ELSE  @AddressSource
			  END  
			)


			);

    SET @RequestAddressIDOut = SCOPE_IDENTITY();
END
GO
