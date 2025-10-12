USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestSupplierDetail_old]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Inserts or updates a RequestSupplierDetail
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestSupplierDetail_old]
    @RequestSupplierDetailID INT
   ,@RequestSupplierIdentificationID INT
   ,@SupplierClassificationID INT
   ,@SupplierSubClassificationID INT
   ,@GovernmentTypeID INT
   ,@IDTypeID INT
   ,@CountryOfOriginID INT
   ,@BusinessStatusID INT
   ,@LegalName VARCHAR(500) = NULL
   ,@TradingName VARCHAR(50) = NULL
   ,@CIPCSuppliedTradingName BIT
   ,@SAIDNumber VARCHAR(50) = NULL
   ,@ForeignIDNumber VARCHAR(50) = NULL
   ,@ForeignPassportNumber VARCHAR(50) = NULL
   ,@WorkPermitNumber VARCHAR(50) = NULL
   ,@SACompanyNumber VARCHAR(50) = NULL
   ,@ForeignCompanyRegistrationNumber VARCHAR(50) = NULL
   ,@InternationalSecuritiesIdentificationNumber VARCHAR(50) = NULL
   ,@SATrustRegistrationNumber VARCHAR(50) = NULL
   ,@ForeignTrustRegistrationNumber VARCHAR(50) = NULL
   ,@AccountingOfficerInternalIdentificationNumber VARCHAR(50) = NULL
   ,@NonProfitOrganisationNumber VARCHAR(50) = NULL
   ,@RegistrationDate VARCHAR(50)
   ,@CreatedUserID INT
   ,@CreatedDate DATETIME
   ,@EditUserID INT
   ,@EditDate DATETIME
   ,@MasterSupplierDetailID INT = NULL
   ,@LastValidationDate DATETIME
   ,@IsListedOnStockExchange BIT = 0
   ,@IsOwnedByNaturalSAPerson BIT = 0
   ,@TotalAnnualTurnoverID INT = NULL
   ,@FinancialYearStartDate DATETIME = NULL
   ,@RequestSupplierDetailIDOut INT OUTPUT
   ,@OoSIDNumber Varchar(50) = null
   ,@SubmitDate DATETIME = null
AS
BEGIN
	SET NOCOUNT ON;

	if(@RegistrationDate is not null AND @RegistrationDate <> '' AND ISDATE(@RegistrationDate) = 1)
	BEGIN
		SET @RegistrationDate = FORMAT(CAST(@RegistrationDate AS datetime), 'yyyy-MM-dd hh:mm:ss tt', 'en-US' );
	END

--Check to insert
	IF (@RequestSupplierDetailID = 0)
		BEGIN
			INSERT INTO [dbo].[RequestSupplierDetail] WITH(ROWLOCK)  
				([RequestSupplierIdentificationID]
				,[SupplierClassificationID]
				,[SupplierSubClassificationID]
				,[GovernmentTypeID]
				,[IDTypeID]
				,[CountryOfOriginID]
				,[BusinessStatusID]
				,[LegalName]
				,[TradingName]
				,[SAIDNumber]
				,[ForeignIDNumber]
				,[ForeignPassportNumber]
				,[WorkPermitNumber]
				,[SACompanyNumber]
				,[ForeignCompanyRegistrationNumber]
				,[InternationalSecuritiesIdentificationNumber]
				,[SATrustRegistrationNumber]
				,[ForeignTrustRegistrationNumber]
				,[AccountingOfficerInternalIdentificationNumber]
				,[NonProfitOrganisationNumber]
				,[RegistrationDate]
				,[CreatedUserID]
				,[CreatedDate]
				,[EditUserID]
				,[EditDate]
				,[MasterSupplierDetailID]
				,[CIPCSuppliedTradingName]
				,[LastValidationDate]
				,[IsListedOnStockExchange]
				,[IsOwnedByNaturalSAPerson]
				,[TotalAnnualTurnoverID]
				,[FinancialYearStartDate]
				,[OoSIDNumber]
				,[SubmitDate])
			VALUES
				(@RequestSupplierIdentificationID
				,@SupplierClassificationID
				,@SupplierSubClassificationID
				,@GovernmentTypeID
				,@IDTypeID
				,@CountryOfOriginID
				,@BusinessStatusID
				,@LegalName
				,@TradingName
				,@SAIDNumber
				,@ForeignIDNumber
				,@ForeignPassportNumber
				,@WorkPermitNumber
				,@SACompanyNumber
				,@ForeignCompanyRegistrationNumber
				,@InternationalSecuritiesIdentificationNumber
				,@SATrustRegistrationNumber
				,@ForeignTrustRegistrationNumber
				,@AccountingOfficerInternalIdentificationNumber
				,@NonProfitOrganisationNumber
				,@RegistrationDate
				,@CreatedUserID
				,@CreatedDate
				,@EditUserID
				,@EditDate
				,@MasterSupplierDetailID
				,@CIPCSuppliedTradingName
				,@LastValidationDate
				,@IsListedOnStockExchange
				,@IsOwnedByNaturalSAPerson
				,@TotalAnnualTurnoverID
				,@FinancialYearStartDate
				,@OoSIDNumber
				,@SubmitDate);

			SET @RequestSupplierDetailIDOut = SCOPE_IDENTITY();
		END
	ELSE
		BEGIN
			IF (@LastValidationDate) IS NULL
			BEGIN
				SET @LastValidationDate = (SELECT [LastValidationDate] FROM [dbo].[RequestSupplierDetail] WITH(NOLOCK) WHERE [RequestSupplierDetailID] = @RequestSupplierDetailID);
			END
						
			UPDATE [dbo].[RequestSupplierDetail] WITH(ROWLOCK)
			SET
				 [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
				,[SupplierClassificationID] = @SupplierClassificationID
				,[SupplierSubClassificationID] = @SupplierSubClassificationID
				,[GovernmentTypeID] = @GovernmentTypeID
				,[IDTypeID] = @IDTypeID
				,[CountryOfOriginID] = @CountryOfOriginID
				,[BusinessStatusID] = @BusinessStatusID
				,[LegalName] = @LegalName
				,[TradingName] = @TradingName
				,[SAIDNumber] = @SAIDNumber
				,[ForeignIDNumber] = @ForeignIDNumber
				,[ForeignPassportNumber] = @ForeignPassportNumber
				,[WorkPermitNumber] = @WorkPermitNumber
				,[SACompanyNumber] = @SACompanyNumber
				,[ForeignCompanyRegistrationNumber] = @ForeignCompanyRegistrationNumber
				,[InternationalSecuritiesIdentificationNumber] = @InternationalSecuritiesIdentificationNumber
				,[SATrustRegistrationNumber] = @SATrustRegistrationNumber
				,[ForeignTrustRegistrationNumber] = @ForeignTrustRegistrationNumber
				,[AccountingOfficerInternalIdentificationNumber] = @AccountingOfficerInternalIdentificationNumber
				,[NonProfitOrganisationNumber] = @NonProfitOrganisationNumber
				,[RegistrationDate] = @RegistrationDate
				,[CreatedUserID] = @CreatedUserID
				,[CreatedDate] = @CreatedDate
				,[EditUserID] = @EditUserID
				,[EditDate] = @EditDate
				,[MasterSupplierDetailID] = @MasterSupplierDetailID
				,[CIPCSuppliedTradingName] = @CIPCSuppliedTradingName
				,[LastValidationDate] = @LastValidationDate
				,[IsListedOnStockExchange] = @IsListedOnStockExchange
				,[IsOwnedByNaturalSAPerson] = @IsOwnedByNaturalSAPerson
				,[TotalAnnualTurnoverID] = @TotalAnnualTurnoverID
				,[FinancialYearStartDate] = @FinancialYearStartDate
				,[OoSIDNumber] = @OoSIDNumber
				,[SubmitDate] = @SubmitDate
			WHERE
				[RequestSupplierDetailID] = @RequestSupplierDetailID;

			SET @RequestSupplierDetailIDOut = @RequestSupplierDetailID;
		END
END
GO
