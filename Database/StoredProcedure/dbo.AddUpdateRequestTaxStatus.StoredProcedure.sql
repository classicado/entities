USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestTaxStatus]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[AddUpdateRequestTaxStatus]
		@RequestTaxStatusID int,
		@TaxClearanceCertificateExpiryDate date,
		@IsValidCertificate bit,
		@ValidationResponse varchar(max),
		@RequestTaxStatusIDOUT int OUT,
		@IsNewTaxPayer bit = 0
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
        IF (@RequestTaxStatusID IS NULL OR @RequestTaxStatusID = 0)
        BEGIN
            INSERT  INTO [dbo].[RequestTaxStatus]
				([TaxClearanceCertificateExpiryDate]
				,[IsValidCertificate]
				,[ValidationResponse]
				,[IsNewTaxPayer])
            VALUES
                (@TaxClearanceCertificateExpiryDate
                ,@IsValidCertificate
                ,@ValidationResponse
				,@IsNewTaxPayer);

            SET @RequestTaxStatusIDOUT = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE [dbo].[RequestTaxStatus]
            SET
                 [TaxClearanceCertificateExpiryDate] = @TaxClearanceCertificateExpiryDate
				,[IsValidCertificate] = @IsValidCertificate
				,[ValidationResponse] = @ValidationResponse
				,[IsNewTaxPayer] = @IsNewTaxPayer
            WHERE 
                [RequestTaxStatusID] = @RequestTaxStatusID;

            SET @RequestTaxStatusIDOUT = @RequestTaxStatusID;

        END
END
GO
