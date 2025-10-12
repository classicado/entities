USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterTaxStatus]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date: 2016-07-05
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterTaxStatus]
		@MasterTaxStatusID int,
		@TaxClearanceCertificateExpiryDate date,
		@IsValidCertificate bit,
		@ValidationResponse varchar(max),
		@MasterTaxStatusIDOUT int OUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@MasterTaxStatusID  = 0)
        BEGIN
            INSERT  INTO [dbo].[MasterTaxStatus]
				([TaxClearanceCertificateExpiryDate]
				,[IsValidCertificate]
				,[ValidationResponse])
            VALUES
                (@TaxClearanceCertificateExpiryDate
                ,@IsValidCertificate
                ,@ValidationResponse);

            SET @MasterTaxStatusIDOUT = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE [dbo].[MasterTaxStatus]
            SET
                 [TaxClearanceCertificateExpiryDate] = @TaxClearanceCertificateExpiryDate
				,[IsValidCertificate] = @IsValidCertificate
				,[ValidationResponse] = @ValidationResponse
            WHERE 
                [MasterTaxStatusID] = @MasterTaxStatusID;

            SET @MasterTaxStatusIDOUT = @MasterTaxStatusID;
        END
END

GO
