USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MunSupOutstandingRecordsNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ===================================================================================================
-- Author:      Adolf Mapadimeng 
-- Create date: 2025-08-08
-- Description: Checks for outstanding preloaded bank accounts and sends email notification if records exist
-- ===================================================================================================
CREATE   PROCEDURE [dbo].[MunSupOutstandingRecordsNotification]
    @email_profile_name VARCHAR(100) = 'DBMail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    -- Set email recipients based on server environment
    DECLARE @emailRecipients VARCHAR(500) = 'adolf.mapadimeng@treasury.gov.za;';
	
    SET @emailRecipients = 
    CASE LOWER(@@servername)
        WHEN 'devcsdsqlv1\sql2012'   THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
        WHEN 'testcsdsqlv1\sql2012'  THEN 'CSD.Test@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;CSD.Support@treasury.gov.za'
        WHEN 'uatcsdsqlv1\sql2012'   THEN 'CSD.Support@treasury.gov.za'
        WHEN 'uatcsdsqlv2\sql2012'   THEN 'CSD.Support@treasury.gov.za'
        WHEN 'prodcsdsqlv1\sql2012'  THEN 'CSD.Support@treasury.gov.za'
        WHEN 'prodcsdsqlv2\sql2012'  THEN 'CSD.Support@treasury.gov.za'
        WHEN 'prodcsdsqlv5'          THEN 'CSD.Support@treasury.gov.za'
    END

    -- Variables for email construction
    DECLARE @xml NVARCHAR(MAX)
    DECLARE @body NVARCHAR(MAX)
    DECLARE @subject NVARCHAR(MAX)
    DECLARE @recordCount INT = 0

    -- Table variable to store outstanding records
    DECLARE @OutstandingRecords TABLE(
        AccountNumber VARCHAR(50),
        LastFilename VARCHAR(255),
        CreatedDate DATETIME,
        EditDate DATETIME,
        DaysOld INT,

		PreLoadedBankAccountID INT,

		IDNumber VARCHAR(255),
OoSNumber VARCHAR(255),
OoSType VARCHAR(255),
IsVerified VARCHAR(255),
Title VARCHAR(255),
Initials VARCHAR(255),
FirstName VARCHAR(255),
LastNameCompanyName VARCHAR(255),
BankCode VARCHAR(255),
BranchName VARCHAR(255),
BranchNumber VARCHAR(255),
AccountType VARCHAR(255), 
AccountStatus VARCHAR(255),
ReasonCode VARCHAR(255), 
BankVerificationStatusID VARCHAR(255),
BankVerificationStatusID2 VARCHAR(255)

    );

    -- Get outstanding records using the CTE logic
    WITH PreLoadedWithUploadFlag AS (
        SELECT 
            (
                SELECT TOP 1 
                    CASE WHEN B.UploadDownload = 'UPLOAD' THEN 1 ELSE 0 END
                FROM SafetyNetLogBatch B WITH(NOLOCK)  
                INNER JOIN SafetyNetLogBatchV2Suppliers S WITH(NOLOCK) ON S.LogID = B.LogID
                INNER JOIN SafetyNetLogBatchV2BankAccounts BA WITH(NOLOCK) ON BA.SafetyNetLogBatchV2SupplierID = S.SafetyNetLogBatchV2SupplierID
                WHERE BA.BankAccountNumber = p.AccountNumber 
                ORDER BY B.BatchDate DESC
            ) AS IsLastRecordUpload,
            (
                SELECT TOP 1 B.[FileName]
                FROM SafetyNetLogBatch B WITH(NOLOCK)  
                INNER JOIN SafetyNetLogBatchV2Suppliers S WITH(NOLOCK) ON S.LogID = B.LogID
                INNER JOIN SafetyNetLogBatchV2BankAccounts BA WITH(NOLOCK) ON BA.SafetyNetLogBatchV2SupplierID = S.SafetyNetLogBatchV2SupplierID
                WHERE BA.BankAccountNumber = p.AccountNumber 
                ORDER BY B.BatchDate DESC
            ) AS LastFilename,
            p.PreLoadedBankAccountID,
            p.IDNumber,
            p.OoSNumber,
            p.OoSType,
            p.IsVerified,
            p.Title,
            p.Initials,
            p.FirstName,
            p.LastNameCompanyName,
            p.BankCode,
            p.BranchName,
            p.BranchNumber,
            p.AccountType,
            p.AccountNumber,
            p.AccountStatus,
            p.ReasonCode,
            p.CreatedDate,
            p.EditDate,
            p.BankVerificationStatusID,
            p.BankVerificationStatusID2,
            CASE 
                WHEN p.EditDate IS NOT NULL THEN DATEDIFF(DAY, p.EditDate, GETDATE())
                ELSE DATEDIFF(DAY, p.CreatedDate, GETDATE())
            END AS DaysOld
        FROM MDPreLoadedBankAccounts p WITH(NOLOCK) 
        WHERE p.CreatedDate > DATEADD(DAY, -60, GETDATE()) OR p.EditDate > DATEADD(DAY, -60, GETDATE())
    )
    INSERT INTO @OutstandingRecords (LastFilename, PreLoadedBankAccountID, IDNumber, OoSNumber, OoSType, IsVerified, Title, Initials, FirstName, LastNameCompanyName, BankCode, BranchName, BranchNumber, AccountType, AccountNumber, AccountStatus, ReasonCode, CreatedDate, EditDate, BankVerificationStatusID, BankVerificationStatusID2, DaysOld)
    SELECT 
        LastFilename,
        PreLoadedBankAccountID,
        IDNumber,
        OoSNumber,
        OoSType,
        IsVerified,
        Title,
        Initials,
        FirstName,
        LastNameCompanyName,
        BankCode,
        BranchName,
        BranchNumber,
        AccountType,
        AccountNumber,
        AccountStatus,
        ReasonCode,
        CreatedDate,
        EditDate,
        BankVerificationStatusID,
        BankVerificationStatusID2,
        DaysOld
    FROM PreLoadedWithUploadFlag
    WHERE IsLastRecordUpload = 0  -- Outstanding P file /V file required
    ORDER BY DaysOld DESC, AccountNumber;

    -- Get count of outstanding records
    SELECT @recordCount = COUNT(*) FROM @OutstandingRecords;

    -- Only send email if there are outstanding records
    IF @recordCount > 0
    BEGIN
        -- Build XML for table data
        SET @xml = CAST((
            SELECT 
                ISNULL(LastFilename, 'N/A') AS 'td',
                '', PreLoadedBankAccountID AS 'td',
                '', ISNULL(IDNumber, 'N/A') AS 'td',
                '', ISNULL(OoSNumber, 'N/A') AS 'td',
                '', ISNULL(OoSType, 'N/A') AS 'td',
                '', CASE WHEN IsVerified = 1 THEN 'Yes' ELSE 'No' END AS 'td',
                '', ISNULL(Title, 'N/A') AS 'td',
                '', ISNULL(Initials, 'N/A') AS 'td',
                '', ISNULL(FirstName, 'N/A') AS 'td',
                '', ISNULL(LastNameCompanyName, 'N/A') AS 'td',
                '', ISNULL(BankCode, 'N/A') AS 'td',
                '', ISNULL(BranchName, 'N/A') AS 'td',
                '', ISNULL(BranchNumber, 'N/A') AS 'td',
                '', ISNULL(AccountType, 'N/A') AS 'td',
                '', ISNULL(AccountNumber, 'N/A') AS 'td',
                '', ISNULL(AccountStatus, 'N/A') AS 'td',
                '', ISNULL(ReasonCode, 'N/A') AS 'td',
                '', FORMAT(CreatedDate, 'dd-MM-yyyy HH:mm') AS 'td',
                '', CASE WHEN EditDate IS NOT NULL THEN FORMAT(EditDate, 'dd-MM-yyyy HH:mm') ELSE 'N/A' END AS 'td',
                '', ISNULL(BankVerificationStatusID, 0) AS 'td',
                '', ISNULL(BankVerificationStatusID2, 0) AS 'td',
                '', DaysOld AS 'td'
            FROM @OutstandingRecords
            ORDER BY DaysOld DESC, AccountNumber
            FOR XML PATH('tr'), ELEMENTS 
        ) AS NVARCHAR(MAX))

        -- Build HTML email body
        SET @body = '<html><body>
        <h3>Outstanding Preloaded Bank Accounts Notification</h3>
        <p>
            <b>Total Outstanding Records: ' + CAST(@recordCount AS VARCHAR(10)) + '</b><br>
            <b>Generated: ' + FORMAT(GETDATE(), 'dd-MM-yyyy HH:mm') + '</b><br><br>
            The following bank accounts require processing (P file/V file upload required):
        </p>
        
        <table border="1" cellpadding="5" cellspacing="0" style="border-collapse: collapse;">
            <tr style="background-color: #f2f2f2;">
                <th>Last Filename</th>
                <th>ID</th>
                <th>ID Number</th>
                <th>OoS Number</th>
                <th>OoS Type</th>
                <th>Is Verified</th>
                <th>Title</th>
                <th>Initials</th>
                <th>First Name</th>
                <th>Last Name/Company</th>
                <th>Bank Code</th>
                <th>Branch Name</th>
                <th>Branch Number</th>
                <th>Account Type</th>
                <th>Account Number</th>
                <th>Account Status</th>
                <th>Reason Code</th>
                <th>Created_Date</th>
                <th>Edit____Date</th>
                <th>Bank Ver Status ID</th>
                <th>Bank Ver Status ID2</th>
                <th>Days Old</th>
            </tr>'
        
        SET @body = @body + ISNULL(@xml, '') + '</table>
        <br>
        <p><i>This notification is sent automatically when outstanding records are detected.</i></p>
        <p>
            Kind Regards <br>
            CSD Service Mail
        </p>
        </body></html>'

        -- Set email subject
        SET @subject = 'Outstanding Preloaded Bank Accounts - ' + CAST(@recordCount AS VARCHAR(10)) + ' records require attention - ' + FORMAT(GETDATE(), 'dd-MM-yyyy HH:mm');

        -- Send email
        EXEC msdb.dbo.sp_send_dbmail 
            @profile_name = @email_profile_name,
            @recipients = @emailRecipients,
            @subject = @subject,
            @body = @body,
            @body_format = 'HTML';

        PRINT 'Email notification sent for ' + CAST(@recordCount AS VARCHAR(10)) + ' outstanding records.';
    END
    ELSE
    BEGIN
        PRINT 'No outstanding records found. Email notification not sent.';
    END

END
GO
