USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestOwnershipNonNatural]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestOwnershipNonNatural]
(
	@RequestOwnershipNonNaturalID Int,
	@MasterOwnershipNonNaturalID Int,
	@LegalName Varchar(500),
	--@TradingName Varchar(50),
	@SharesInterestPercentage Numeric(18, 2),
	@IsActive Bit,
	@CreatedUserID Int,
	@CreatedDate Datetime,
	@EditUserID Int,
	@EditDate Datetime,
	@RequestOwnershipNonNaturalIDOut Int Output,
	@SupplierNumber Varchar(11),
	--Added by CSD: Emmanuel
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
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    IF(@RequestOwnershipNonNaturalID = 0)
	BEGIN

		INSERT INTO [dbo].[RequestOwnershipNonNatural]
			   ([MasterOwnershipNonNaturalID]
			   ,[LegalName]
			   --,[TradingName]
			   ,[SharesInterestPercentage]
			   ,[IsActive]
			   ,[CreatedUserID]
			   ,[CreatedDate]
			   ,[EditUserID]
			   ,[EditDate]
			   ,[SupplierNumber]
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
			   (@MasterOwnershipNonNaturalID
			   ,@LegalName
			   --,@TradingName
			   ,@SharesInterestPercentage
			   ,@IsActive
			   ,@CreatedUserID
			   ,@CreatedDate
			   ,@EditUserID
			   ,@EditDate
			   ,@SupplierNumber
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
		SET @RequestOwnershipNonNaturalIDOut = SCOPE_IDENTITY()

	END ELSE
	BEGIN
		UPDATE [dbo].[RequestOwnershipNonNatural]
		   SET [MasterOwnershipNonNaturalID] = @MasterOwnershipNonNaturalID
			  ,[LegalName] = @LegalName
			  --,[TradingName] = @TradingName
			  ,[SharesInterestPercentage] = @SharesInterestPercentage
			  ,[IsActive] = @IsActive
			  ,[EditUserID] = @EditUserID
			  ,[EditDate] = @EditDate
			  ,[SupplierNumber] = @SupplierNumber
			  --Added by CSD: Emmanuel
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
			RequestOwnershipNonNaturalID = @RequestOwnershipNonNaturalID

		SET @RequestOwnershipNonNaturalIDOut = @RequestOwnershipNonNaturalID
	END
END
GO
