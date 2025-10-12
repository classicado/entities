USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestTax]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateRequestTax]
     @RequestTaxID INT
	,@MasterTaxID INT
    ,@IsRegistered BIT
    ,@IncomeTaxStatusID INT = NULL
    ,@IncomeTaxNumber VARCHAR(50)
    ,@PAYEStatusID INT = NULL
    ,@PAYENumber VARCHAR(50)
    ,@VATStatusID INT = NULL
    ,@VATNumber VARCHAR(50)
    ,@LastValidationDate DATETIME
    ,@NextValidationDate DATETIME
    ,@TaxClearanceCertificateExpiryDate DATETIME
    ,@CreatedUserID INT
    ,@CreatedDate DATETIME
    ,@EditUserID INT
    ,@EditDate DATETIME
    ,@IsValidCertificate BIT
    ,@IsVATVendor BIT = 0
	,@ValidationResponse VARCHAR(MAX)
	,@TaxPinNumber VARCHAR(100) = NULL
    ,@RequestTaxIDOut INT OUTPUT
	,@SubmitDate DATETIME = null
	,@IsNewTaxPayer BIT = 0

AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@RequestTaxID = 0)
        BEGIN
            INSERT INTO [dbo].[RequestTax]
                    ([IsRegistered]
					,[IncomeTaxStatusID]
                    ,[IncomeTaxNumber]
					,[PAYEStatusID]
                    ,[PAYENumber]
					,[VATStatusID]
                    ,[VATNumber]
                    ,[LastValidationDate]
                    ,[NextValidationDate]
                    ,[TaxClearanceCertificateExpiryDate]
                    ,[CreatedUserID]
                    ,[CreatedDate]
                    ,[EditUserID]
                    ,[EditDate]
                    ,[IsValidCertificate]
					,[ValidationResponse]
					,[MasterTaxID]
					,[IsVATVendor]
					,[TaxPinNumber]
					,[SubmitDate]
					,[IsNewTaxPayer])
            VALUES
                    (@IsRegistered
                    ,@IncomeTaxStatusID
                    ,@IncomeTaxNumber
                    ,@PAYEStatusID
                    ,@PAYENumber
                    ,@VATStatusID
                    ,@VATNumber
                    ,@LastValidationDate
                    ,@NextValidationDate
                    ,@TaxClearanceCertificateExpiryDate
                    ,@CreatedUserID
                    ,@CreatedDate
                    ,@EditUserID
                    ,@EditDate
                    ,@IsValidCertificate
					,@ValidationResponse
					,@MasterTaxID
					,@IsVATVendor
					,@TaxPinNumber
					,@SubmitDate
					,@IsNewTaxPayer);

            SET @RequestTaxIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN

            UPDATE
                [dbo].[RequestTax]
            SET
                [IsRegistered] = @IsRegistered
				,[IncomeTaxStatusID] = @IncomeTaxStatusID
                ,[IncomeTaxNumber] = @IncomeTaxNumber
				,[PAYEStatusID] = @PAYEStatusID
                ,[PAYENumber] = @PAYENumber
				,[VATStatusID] = @VATStatusID
                ,[VATNumber] = @VATNumber
                ,[LastValidationDate] = @LastValidationDate
                ,[NextValidationDate] = @NextValidationDate
                ,[TaxClearanceCertificateExpiryDate] = @TaxClearanceCertificateExpiryDate
                ,[CreatedUserID] = @CreatedUserID
                ,[CreatedDate] = @CreatedDate
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
                ,[IsValidCertificate] = @isValidCertificate
				,[ValidationResponse] = @ValidationResponse
				,[MasterTaxID] = @MasterTaxID
				,[IsVATVendor] = @IsVATVendor
				,[TaxPinNumber] = @TaxPinNumber
				,[SubmitDate] = @SubmitDate
				,[IsNewTaxPayer] = @IsNewTaxPayer
            WHERE
                RequestTaxID = @RequestTaxID;

            SET @RequestTaxIDOut = @RequestTaxID;
        END
END
GO
