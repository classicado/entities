USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditBankAccountsDB]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=====================================================================================


-- [dbo].[RPTAuditBankAccountsDB] 'MAAA0059314','2024-07-25','2024-07-25','2024-07-25'
--=====================================================================================

CREATE PROCEDURE [dbo].[RPTAuditBankAccountsDB]
    @SupplierNumber VARCHAR(11),
    @StartDate DATETIME = NULL,
    @EndDate DATETIME = NULL,
    @EffectiveDate DATETIME
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    DECLARE @MasterSupplierIdentificationID INT;
    DECLARE @HistoryStartDate DATETIME;

    -- Get Supplier Identification ID
    SELECT TOP 1 
        @MasterSupplierIdentificationID = MasterSupplierIdentificationID 
    FROM MasterSupplierIdentification 
    WHERE SupplierNumber = @SupplierNumber;

    -- Get Historical Start Date
    SELECT TOP 1 
        @HistoryStartDate = CreatedDate 
    FROM MasterSupplierIdentification 
    WHERE SupplierNumber = @SupplierNumber;

    -- Temp table to hold bank account data
    DECLARE @SIBankA TABLE (
        ID INT IDENTITY(1,1) NOT NULL,
        AccountHolder VARCHAR(8000),
        AccountNumber VARCHAR(50),
        BankName VARCHAR(8000),
        IsPreferredAccount VARCHAR(10),
        IsActive VARCHAR(10),
        EditDate DATETIME,
        IsLinkedToIdentifier VARCHAR(10),
        StatusChange VARCHAR(10) NULL
    );

    -- Insert data from RequestSupplierIdentification and related tables
    INSERT INTO @SIBankA (AccountHolder, AccountNumber, BankName, IsPreferredAccount, IsActive, EditDate, IsLinkedToIdentifier)
 SELECT DISTINCT 
        rba.AccountHolder,
        rba.AccountNumber,
        rba.BankName,
        CASE WHEN rba.IsPreferredAccount = 1 THEN 'Yes' ELSE 'No' END AS IsPreferredAccount,
        CASE WHEN rba.isactive = 1 THEN 'Yes' ELSE 'No' END AS IsActive,
        rba.EditDate,
        CASE WHEN rba.IsIdentifierLinkedAtBank = 1 THEN 'Yes' ELSE 'No' END AS islinkedtoIdentifier
    FROM RequestSupplierIdentification a WITH (NOLOCK)
    INNER JOIN LinkRequestSupplierBankAccount lrba WITH (NOLOCK)
        ON lrba.RequestSupplierIdentificationID = a.RequestSupplierIdentificationID
        AND a.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
    INNER JOIN RequestBankAccount rba WITH (NOLOCK)
        ON rba.RequestBankAccountID = lrba.RequestBankAccountID AND BankVerificationStatusID NOT IN (2,3,5)
    INNER JOIN LinkRequestSupplier lrs ON a.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
    LEFT JOIN Request r ON r.RequestID = lrs.RequestID AND r.RequestStateID = 5
  
    ORDER BY rba.AccountNumber, rba.EditDate;
-- Status change determination
    UPDATE a
    SET a.StatusChange = CASE 
        WHEN a.AccountNumber = b.AccountNumber
            AND a.AccountHolder = b.AccountHolder 
            AND a.BankName = b.BankName
            AND a.IsPreferredAccount = b.IsPreferredAccount
            AND a.IsLinkedToIdentifier = b.IsLinkedToIdentifier
            AND a.IsActive = b.IsActive
        THEN 'No'
        ELSE 'Yes'
    END
FROM @SIBankA a
LEFT JOIN @SIBankA b ON a.ID = b.ID + 1;


    -- Select results
SELECT 
    AccountHolder,
    AccountNumber,
    BankName,
    IsPreferredAccount,
     ID, 
    StatusChange,
    EditDate,
    IsActive,
    IsLinkedToIdentifier
FROM @SIBankA
ORDER BY AccountNumber,EditDate DESC


END
GO
