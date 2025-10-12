USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterSupplierDetail]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MasterSupplierDetail
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterSupplierDetail]
    @MasterSupplierDetailID INT
   ,@MasterSupplierIdentificationID INT
   ,@SupplierClassificationID INT
   ,@SupplierSubClassificationID INT
   ,@GovernmentTypeID INT
   ,@IDTypeID INT
   ,@CountryOfOriginID INT
   ,@BusinessStatusID INT
   ,@IndustryClassificationID INT
   ,@LegalName VARCHAR(500)
   ,@TradingName VARCHAR(50)
   ,@CIPCSuppliedTradingName BIT
   ,@SAIDNumber VARCHAR(50)
   ,@ForeignIDNumber VARCHAR(50)
   ,@ForeignPassportNumber VARCHAR(50)
   ,@WorkPermitNumber VARCHAR(50)
   ,@SACompanyNumber VARCHAR(50)
   ,@ForeignCompanyRegistrationNumber VARCHAR(50)
   ,@InternationalSecuritiesIdentificationNumber VARCHAR(50)
   ,@SATrustRegistrationNumber VARCHAR(50)
   ,@ForeignTrustRegistrationNumber VARCHAR(50)
   ,@NonProfitOrganisationNumber VARCHAR(50)
   ,@AccountingOfficerInternalIdentificationNumber VARCHAR(50)
   ,@RegistrationDate VARCHAR(50)
   ,@CreatedUserID INT
   ,@CreatedDate DATETIME
   ,@EditUserID INT
   ,@EditDate DATETIME
   ,@LastValidationDate DATETIME
   ,@IsListedOnStockExchange BIT
   ,@IsOwnedByNaturalSAPerson BIT
   ,@TotalAnnualTurnoverID INT = NULL
   ,@FinancialYearStartDate DATETIME = NULL
   ,@MasterSupplierDetailIDOut INT OUTPUT
   ,@OoSIDNumber Varchar(50) = null
AS
BEGIN
    SET NOCOUNT ON;

	if(@RegistrationDate is not null AND @RegistrationDate <> '' AND ISDATE(@RegistrationDate) = 1)
	BEGIN
		SET @RegistrationDate = FORMAT(CAST(@RegistrationDate AS datetime), 'yyyy-MM-dd hh:mm:ss tt', 'en-US' );
	END

	--Check to insert
       IF (@MasterSupplierDetailID = 0 )
        BEGIN
            INSERT INTO [dbo].[MasterSupplierDetail]
				([MasterSupplierIdentificationID]
				,[SupplierClassificationID]
				,[SupplierSubClassificationID]
				,[GovernmentTypeID]
				,[IDTypeID]
				,[CountryOfOriginID]
				,[BusinessStatusID]
				,[IndustryClassificationID]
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
				,[CIPCSuppliedTradingName]
				,[LastValidationDate]
				,[IsListedOnStockExchange]
				,[IsOwnedByNaturalSAPerson]
				,[TotalAnnualTurnoverID]
				,[FinancialYearStartDate]
				,[OoSIDNumber])
            VALUES
				(@MasterSupplierIdentificationID
				,@SupplierClassificationID
				,@SupplierSubClassificationID
				,@GovernmentTypeID
				,@IDTypeID
				,@CountryOfOriginID
				,@BusinessStatusID
				,@IndustryClassificationID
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
				,@CIPCSuppliedTradingName
				,@LastValidationDate
				,@IsListedOnStockExchange
				,@IsOwnedByNaturalSAPerson
				,@TotalAnnualTurnoverID
				,@FinancialYearStartDate
				,@OoSIDNumber)

            SET @MasterSupplierDetailIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MasterSupplierDetail]
            SET
			 [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
			 ,[SupplierClassificationID] = @SupplierClassificationID
			 ,[SupplierSubClassificationID] = @SupplierSubClassificationID
			 ,[GovernmentTypeID] = @GovernmentTypeID
			 ,[IDTypeID] = @IDTypeID
			 ,[CountryOfOriginID] = @CountryOfOriginID
			 ,[BusinessStatusID] = @BusinessStatusID
			 ,[IndustryClassificationID] = @IndustryClassificationID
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
			 ,[EditUserID] = @EditUserID
			 ,[EditDate] = @EditDate
			 ,[CIPCSuppliedTradingName] = @CIPCSuppliedTradingName
			 ,[LastValidationDate] = @LastValidationDate
			 ,[IsListedOnStockExchange] = @IsListedOnStockExchange
			 ,[IsOwnedByNaturalSAPerson] = @IsOwnedByNaturalSAPerson
			 ,[TotalAnnualTurnoverID] = @TotalAnnualTurnoverID
			 ,[FinancialYearStartDate] = @FinancialYearStartDate
			 ,[OoSIDNumber] = @OoSIDNumber
            WHERE
                [MasterSupplierDetailID] = @MasterSupplierDetailID;

            SET @MasterSupplierDetailIDOut = @MasterSupplierDetailID;
        END
END
GO
