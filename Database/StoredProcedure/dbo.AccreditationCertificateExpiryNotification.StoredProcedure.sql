USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AccreditationCertificateExpiryNotification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Sinikiwe Jumba
-- Create date: 10-10-2024
-- Description:	Selects the supplier whose Accredation certificates are about to expire and send emails 
-- =================================================================================================== 
CREATE   PROCEDURE [dbo].[AccreditationCertificateExpiryNotification]
	@email_profile_name varchar (100) = 'CSD Development Mail' 
AS 
BEGIN
	SET NOCOUNT ON;

	/**********************************************************************************
	***  Select the suppliers and contacts details to notify about certificate expiry
	***********************************************************************************/ 
	-- Create the temporary table #CertificatesAndSuppliers with filter on ExpiryDate
	SELECT 
	    lmsa.MasterSupplierIdentificationID,
	    lmsa.MasterAccreditationID,
	    msd.MasterSupplierDetailID,
	    msd.SupplierClassificationID,
	    msd.SupplierSubClassificationID,
	    msd.GovernmentTypeID,
	    msd.IDTypeID,
	    msd.CountryOfOriginID,
	    msd.BusinessStatusID,
	    msd.LegalName,
	    msd.TradingName,
	    msd.SAIDNumber,
	    msd.ForeignIDNumber,
	    msd.ForeignPassportNumber,
	    msd.WorkPermitNumber,
	    msd.SACompanyNumber,
	    msd.ForeignCompanyRegistrationNumber,
	    msd.InternationalSecuritiesIdentificationNumber,
	    msd.SATrustRegistrationNumber,
	    msd.ForeignTrustRegistrationNumber,
	    msd.AccountingOfficerInternalIdentificationNumber,
	    msd.RegistrationDate,
	    msd.CreatedUserID,
	    msd.CreatedDate,
	    msd.EditUserID,
	    msd.EditDate,
	    msd.IndustryClassificationID,
	    msd.CIPCSuppliedTradingName,
	    msd.DateOperationsStarted,
	    msd.LastValidationDate,
	    msd.NonProfitOrganisationNumber,
	    msd.IsListedOnStockExchange,
	    msd.IsOwnedByNaturalSAPerson,
	    msd.OoSIDNumber,
	    msd.FinancialYearStartDate,
	    msd.TotalAnnualTurnoverID,
	    ra.AccreditationBodyID,
	    ra.AccreditationNumber,
	    ra.RegistrationDate AS AccreditationRegistrationDate,
	    ra.ExpiryDate,
	    ra.Description,
	    ra.IsVerified,
	    ra.StatusID,
	    ra.IsActive,
	    ra.EditDate AS AccreditationEditDate,
	    ra.EditUser AS AccreditationEditUser,
	    ra.CreatedDate AS AccreditationCreatedDate,
	    ra.CreatedUserID AS AccreditationCreatedUserID,
	    ra.LastVerificationDate
	INTO #CertificatesAndSuppliers
	FROM LinkMasterSupplierAccreditation lmsa
	INNER JOIN MasterSupplierDetail msd
	    ON lmsa.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID
	INNER JOIN MasterAccreditation ra
	    ON lmsa.MasterAccreditationID = ra.MasterAccreditationID
	WHERE 
	    ra.ExpiryDate BETWEEN GETDATE() AND DATEADD(DAY, 7, GETDATE()) -- Expires in the next 7 days
	    OR ra.ExpiryDate BETWEEN DATEADD(DAY, -3, GETDATE()) AND GETDATE() -- Expired within the last 3 days
	    OR CAST(ra.ExpiryDate AS DATE) = CAST(GETDATE() AS DATE); -- Expire today

	-- Query the temporary table to verify the filtered data
	-- SELECT * FROM #CertificatesAndSuppliers;

	
	-- Create temporary table of users with common UserID
	SELECT 
	    cd.ContactDetailsID,
	    cd.UserID,
	    cd.Email,
	    cd.Name,
	    cd.Surname
	INTO #CommonUsers
	FROM 
	    #CertificatesAndSuppliers cs 
	INNER JOIN ContactDetails cd
	    ON cs.CreatedUserID = cd.UserID 
	WHERE cs.CreatedUserID IS NOT NULL;

	-- Update Accreditation for expired certificates
	UPDATE ra
	SET ra.StatusID = 5 
	FROM MasterAccreditation ra
	WHERE ra.ExpiryDate <= GETDATE()
	  AND ra.StatusID != 5 
	  AND ra.AccreditationBodyID NOT IN (2558, 2548, 2560);

	/*************************************************************************************************
	**************        Prepare the email notification for expiring certificates
	**************************************************************************************************/

	DECLARE @bodyMsg NVARCHAR(MAX);
	DECLARE @subject NVARCHAR(MAX);
	DECLARE @FirstName NVARCHAR(100);
	DECLARE @LastName NVARCHAR(100);
	DECLARE @EmailAddress NVARCHAR(200);
	DECLARE @LegalName NVARCHAR(100);
	DECLARE @CertificateType NVARCHAR(100);
	DECLARE @IssuedBy NVARCHAR(100);
	DECLARE @CertificateIssueExpiryDate DATE;
	DECLARE @UserID INT;  -- UserID for inbox
	DECLARE @CommunicationTypeID INT = (SELECT TOP 1 t.CommunicationTypeID FROM MDCommunicationType t WHERE t.Code = '01');
	DECLARE @CreatedDate DATETIME = GETDATE();
	DECLARE @UserInboxIDOut UNIQUEIDENTIFIER = NULL;

	-- Loop through users and send emails
DECLARE @index INT = 1; -- Start from 1 (1-based index)

WHILE (@index <= (SELECT COUNT(*) FROM #CommonUsers))
BEGIN
    -- Fetch user and certificate details using a derived table with ROW_NUMBER
    ;WITH CTE_UserDetails AS (
        SELECT 
            cu.UserID,
            cu.Name,
            cu.Surname,
            cu.Email,
            cs.LegalName,
            ra.ExpiryDate,
            ra.Description AS CertificateType,
            ROW_NUMBER() OVER (ORDER BY cu.ContactDetailsID) AS rn
        FROM #CommonUsers cu
        INNER JOIN #CertificatesAndSuppliers cs ON cu.UserID = cs.CreatedUserID
        INNER JOIN MasterAccreditation ra ON cs.MasterAccreditationID = ra.MasterAccreditationID
    )
    
    SELECT 
        @UserID = UserID,
        @FirstName = Name,
        @LastName = Surname,
        @EmailAddress = Email,
        @LegalName = LegalName,
        @CertificateIssueExpiryDate = ExpiryDate,
        @CertificateType = CertificateType
    FROM CTE_UserDetails
    WHERE rn = @index; -- Use the row number from the CTE

    -- Prepare email body
   -- Prepare email body
SET @bodyMsg = '<table width="900" style="font-family:Verdana; font-size:10pt;">
<tr><td><div style="border-width:2px; border-color:gray; border-style:solid;">
    <div style="margin:15px"><br /><img src="https://secure.csd.gov.za/Images/EmailBanner.jpg" width="900" /><br /><br />
    <div>Dear ' + @FirstName + ' ' + @LastName + ',<br /><br />
    <p>The ' + COALESCE(@CertificateType, 'Certificate') + ' issued by ' + COALESCE(@IssuedBy, 'Unknown Authority') + ' for ' + @LegalName + ' will expire on ' + CAST(@CertificateIssueExpiryDate AS VARCHAR(10)) + '.</p>
    <p>You are required to update the Accreditation Certificate on CSD.</p><br />
    <p><b><u>Note:</u></b> Suppliers with expired Accreditation Certificate information are not considered by Organs of State for procurement opportunities.</p><br />
    <img src="https://secure.csd.gov.za/Images/emailfooter.png" width="900" /><br /></div></div></td></tr></table>';

-- Check if body message is null and assign a default value
IF @bodyMsg IS NULL
BEGIN
    SET @bodyMsg = 'No body message available. Please contact support.';
END

SET @subject = 'Certificate Expiry Notification for ' + @LegalName;

-- Send email
EXEC msdb.dbo.sp_send_dbmail 
    @profile_name = @email_profile_name, 
    @recipients = @EmailAddress, 
    @subject = @subject,
    @body = @bodyMsg,
    @body_format = 'HTML';

-- Optionally: Add notification to user inbox
PRINT 'UserID: ' + CAST(@UserID AS NVARCHAR(100)); -- Ensure you cast to NVARCHAR for concatenation

IF @UserID IS NOT NULL
BEGIN
    -- Ensure @bodyMsg is not NULL before insertion
    IF @bodyMsg IS NOT NULL
    BEGIN
        EXEC AddUpdateUserInbox 
            @UserInboxID = NULL,
            @UserID = @UserID,
            @CommunicationTypeID = @CommunicationTypeID,
            @Email = @EmailAddress,
            @CellphoneNumber = '',
            @Body = @bodyMsg,
            @IsRead = 0,
            @CreatedUserID = 0,
            @CreatedDate = @CreatedDate,
            @Subject = @subject,
            @UserInboxIDOut = @UserInboxIDOut;
    END
    ELSE
    BEGIN
        PRINT 'Error: Body message is NULL. Cannot insert into UserInbox.';
    END
END
    SET @index = @index + 1; -- Move to the next index
END;

	-- Clean up: Drop temporary tables
	IF OBJECT_ID('tempdb..#CertificatesAndSuppliers') IS NOT NULL 
	BEGIN
	    DROP TABLE #CertificatesAndSuppliers;
	END

	IF OBJECT_ID('tempdb..#CommonUsers') IS NOT NULL
	BEGIN
	    DROP TABLE #CommonUsers;
	END
END
GO
