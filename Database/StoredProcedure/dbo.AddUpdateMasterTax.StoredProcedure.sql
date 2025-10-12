USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterTax]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateMasterTax]
     @MasterTaxID INT
    ,@IsRegistered BIT
	,@IncomeTaxStatusID INT = NULL
    ,@IncomeTaxNumber VARCHAR(50)
	,@PAYEStatusID INT = NULL
    ,@PAYENumber VARCHAR(50)
	,@VATStatusID INT = NUL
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
	,@TaxPinNumber VARCHAR(100) =NULL
	,@IsNewTaxPayer  BIT = 0
    ,@MasterTaxIDOut INT OUTPUT
	
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@MasterTaxID = 0)
        BEGIN
            INSERT INTO [dbo].[MasterTax]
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
				,[IsVATVendor]
				,[TaxPinNumber]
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
				,@IsVATVendor
				,@TaxPinNumber
				,@IsNewTaxPayer);

            SET @MasterTaxIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MasterTax]
            SET
                 [IsRegistered] = @IsRegistered
				,[IncomeTaxStatusID] = @IncomeTaxStatusID 
                ,[IncomeTaxNumber] = @IncomeTaxNumber
				,[PAYEStatusID] = @PAYEStatusID 
                ,[PAYENumber] = @PAYENumber
				,[VATStatusID] =  @VATStatusID 
                ,[VATNumber] = @VATNumber
                ,[LastValidationDate] = @LastValidationDate
                ,[NextValidationDate] = @NextValidationDate
                ,[TaxClearanceCertificateExpiryDate] = @TaxClearanceCertificateExpiryDate
                ,[CreatedUserID] = @CreatedUserID
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
                ,[IsValidCertificate] = @isValidCertificate
				,[ValidationResponse] = @ValidationResponse				
				,[IsVATVendor] = @IsVATVendor
				,[TaxPinNumber] = @TaxPinNumber
				,[IsNewTaxPayer] = @IsNewTaxPayer
            WHERE
                [MasterTaxID] = @MasterTaxID;

            SET @MasterTaxIDOut = @MasterTaxID;
        END
END
GO
