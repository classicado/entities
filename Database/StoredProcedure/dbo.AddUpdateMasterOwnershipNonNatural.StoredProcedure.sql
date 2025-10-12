USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterOwnershipNonNatural]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterOwnershipNonNatural]
(
	@MasterOwnershipNonNaturalID Int,
	@LegalName Varchar(500),
	--@TradingName Varchar(50),
	@SharesInterestPercentage Numeric(18, 2),
	@IsActive Bit,
	@CreatedUserID Int,
	@CreatedDate Datetime,
	@EditUserID Int,
	@EditDate Datetime,
	@MasterOwnershipNonNaturalIDOut Int Output,
	@SupplierNumber Varchar(11),
	@SupplierClassificationID int,
	@SupplierSubClassificationID int,
    @IDTypeID int,
    @BusinessStatusID int,
    @GovernmentTypeID int,
    @ForeignCompanyRegistrationNumber varchar(50),
    @InternationalSecuritiesIdentificationNumber varchar(50),
	@SAIDNumber varchar(50),
    @SATrustRegistrationNumber varchar(50),
    @SACompanyNumber varchar(50),
    @ForeignTrustRegistrationNumber varchar(50),
    @AccountingOfficerInternalIdentificationNumber varchar(50),
	@NonProfitOrganisationNumber varchar(500),
	@OoSIDNumber varchar(50)
)
AS
BEGIN
	SET NOCOUNT ON;

    IF(@MasterOwnershipNonNaturalID = 0)
	BEGIN
		INSERT INTO [dbo].[MasterOwnershipNonNatural]
			   ([LegalName]
			   --,[TradingName]
			   ,[SupplierNumber]
			   ,[SharesInterestPercentage]
			   ,[IsActive]
			   ,[CreatedUserID]
			   ,[CreatedDate]
			   ,[EditUserID]
			   ,[EditDate]
			   ,[SupplierClassificationID]
			   ,[SupplierSubClassificationID]
			   ,[IDTypeID]
			   ,[BusinessStatusID]
			   ,[GovernmentTypeID]
			   ,[ForeignCompanyRegistrationNumber]
			   ,[InternationalSecuritiesIdentificationNumber]
			   ,[SATrustRegistrationNumber]
			   ,[SAIDNumber]
			   ,[SACompanyNumber]
			   ,[ForeignTrustRegistrationNumber]
			   ,[AccountingOfficerInternalIdentificationNumber]
			   ,[NonProfitOrganisationNumber]
			   ,[OoSIDNumber])
		 VALUES
			   (@LegalName
			   --,@TradingName
			   ,@SupplierNumber
			   ,@SharesInterestPercentage
			   ,@IsActive
			   ,@CreatedUserID
			   ,@CreatedDate
			   ,@EditUserID
			   ,@EditDate
			   ,@SupplierClassificationID
			   ,@SupplierSubClassificationID
			   ,@IDTypeID
			   ,@BusinessStatusID
			   ,@GovernmentTypeID
			   ,@ForeignCompanyRegistrationNumber
			   ,@InternationalSecuritiesIdentificationNumber
			   ,@SATrustRegistrationNumber
			   ,@SAIDNumber
			   ,@SACompanyNumber
			   ,@ForeignTrustRegistrationNumber
			   ,@AccountingOfficerInternalIdentificationNumber
			   ,@NonProfitOrganisationNumber
			   ,@OoSIDNumber)

		SET @MasterOwnershipNonNaturalIDOut = SCOPE_IDENTITY()
	END ELSE
	BEGIN
		UPDATE [dbo].[MasterOwnershipNonNatural]
		   SET [LegalName] = @LegalName
			  --,[TradingName] = @TradingName
			  ,[SupplierNumber] = @SupplierNumber
			  ,[SharesInterestPercentage] = @SharesInterestPercentage
			  ,[IsActive] = @IsActive
			  ,[EditUserID] = @EditUserID
			  ,[EditDate] = @EditDate
			  ,[SupplierClassificationID] = @SupplierClassificationID
			  ,[SupplierSubClassificationID] = @SupplierSubClassificationID
			  ,[IDTypeID] = @IDTypeID
			  ,[BusinessStatusID] = @BusinessStatusID
			  ,[GovernmentTypeID] = @GovernmentTypeID
			  ,[ForeignCompanyRegistrationNumber] = @ForeignCompanyRegistrationNumber
			  ,[InternationalSecuritiesIdentificationNumber] = @InternationalSecuritiesIdentificationNumber
			  ,[SAIDNumber] = @SAIDNumber
			  ,[SATrustRegistrationNumber] = @SATrustRegistrationNumber
			  ,[SACompanyNumber] = @SACompanyNumber
			  ,[ForeignTrustRegistrationNumber] = @ForeignTrustRegistrationNumber
			  ,[AccountingOfficerInternalIdentificationNumber] = @AccountingOfficerInternalIdentificationNumber
			  ,[NonProfitOrganisationNumber] = @NonProfitOrganisationNumber
			  ,[OoSIDNumber] = @OoSIDNumber
		 WHERE
			MasterOwnershipNonNaturalID = @MasterOwnershipNonNaturalID

			SET @MasterOwnershipNonNaturalIDOut = @MasterOwnershipNonNaturalID
	END
END
GO
