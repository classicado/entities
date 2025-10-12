USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTaxStatusDetails_test]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[GetTaxStatusDetails_test]
    @RequestTaxStatusID INT,
    @MasterTaxStatusID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @RequestTaxStatusID <> 0
    BEGIN 
        SELECT
            [RequestTaxStatusID] AS TaxStatusID,
            [TaxClearanceCertificateExpiryDate],
            [IsValidCertificate],
            [ValidationResponse],
            [IsNewTaxPayer]
        FROM
            [dbo].[RequestTaxStatus] WITH (READPAST)
        WHERE
            [RequestTaxStatusID] = @RequestTaxStatusID;
    END
    ELSE IF @MasterTaxStatusID <> 0
    BEGIN 
        SELECT
            [MasterTaxStatusID] AS TaxStatusID,
            [TaxClearanceCertificateExpiryDate],
            [IsValidCertificate],
            [ValidationResponse],
            [IsNewTaxPayer]
        FROM
            [dbo].[MasterTaxStatus] WITH (READPAST)
        WHERE
            [MasterTaxStatusID] = @MasterTaxStatusID;
    END
END

GO
