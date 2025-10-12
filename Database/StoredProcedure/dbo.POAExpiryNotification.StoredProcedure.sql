USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[POAExpiryNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Description: Sends notifications to suppliers whose Proof of Address (POA) documents are about to expire
-- =============================================
CREATE   PROCEDURE [dbo].[POAExpiryNotification]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail'
AS
BEGIN
    SET NOCOUNT ON;

    -- Create temporary table to store notifications to be sent
    CREATE TABLE #notifications (
        RowNumber INT,
        SupplierNumber VARCHAR(200),
        LegalName VARCHAR(200),
        AddressType VARCHAR(100),
        AddressLine1 VARCHAR(200),
        AddressLine2 VARCHAR(200),
        Country VARCHAR(100),
        Province VARCHAR(100),
        City VARCHAR(100),
        Suburb VARCHAR(100),
        PostalCode VARCHAR(20),
        ExpiryDate DATE,
        ContactName VARCHAR(200),
        ContactSurname VARCHAR(200),
        EmailAddress VARCHAR(200),
        UserID INT,
        RemainingDays INT
    );

    -- Insert records for addresses about to expire
    INSERT INTO #notifications
    SELECT 
        ROW_NUMBER() OVER (ORDER BY doc.ExpiryOfPOA) AS RowNumber,
        doc.SupplierNumber,
        doc.LegalName,
        doc.[Address Type] AS AddressType,
        doc.[Address line 1] AS AddressLine1,
        doc.[Address line 2] AS AddressLine2,
        doc.Country,
        doc.Province,
        doc.City,
        doc.Suburb,
        '' AS PostalCode, -- Add the actual postal code field if available
        doc.ExpiryOfPOA AS ExpiryDate,
        contact.Name AS ContactName,
        contact.Surname AS ContactSurname,
        contact.EmailAddress,
        contact.UserID,
        DATEDIFF(DAY, GETDATE(), doc.ExpiryOfPOA) AS RemainingDays
    FROM [dbo].[DocumentValidationNotification_POA] doc
    CROSS APPLY (
        -- Get Bid Office contacts
        SELECT DISTINCT
            mc.Name,
            mc.Surname,
            mc.EmailAddress,
            ISNULL(u.UserID, c.UserID) AS UserID
        FROM MasterContact mc WITH (NOLOCK)
        INNER JOIN LinkMasterSupplierContact lmsc WITH (NOLOCK)
            ON lmsc.MasterContactID = mc.MasterContactID
        LEFT JOIN LinkMasterContactType lmct WITH (NOLOCK)
            ON lmct.MasterContactID = mc.MasterContactID
        INNER JOIN MDContactType mdct WITH (NOLOCK)
            ON mdct.ContactTypeID = lmct.ContactTypeID
        LEFT JOIN LinkMasterContactUser u WITH (NOLOCK)
            ON u.MasterContactID = mc.MasterContactID
        LEFT JOIN ContactDetails c WITH (NOLOCK)
            ON c.Email = mc.EmailAddress
        WHERE mdct.Name = 'Bid Office'
            AND mc.IsActive = 1
            AND lmsc.MasterSupplierID = doc.SupplierNumber
    ) contact
    WHERE DATEDIFF(DAY, GETDATE(), doc.ExpiryOfPOA) IN (30, 7, 1)
      --  AND doc.ValidatedByOoS = 1;  -- Only include validated addresses

    -- Process each notification
    DECLARE @index INT = 0;
    DECLARE @maxRow INT = (SELECT MAX(RowNumber) FROM #notifications);

    WHILE (@index < @maxRow)
    BEGIN
        SET @index = @index + 1;

        DECLARE @SupplierNumber VARCHAR(200);
        DECLARE @LegalName VARCHAR(200);
        DECLARE @AddressLine1 VARCHAR(200);
        DECLARE @AddressLine2 VARCHAR(200);
        DECLARE @Country VARCHAR(100);
        DECLARE @Province VARCHAR(100);
        DECLARE @City VARCHAR(100);
        DECLARE @Suburb VARCHAR(100);
        DECLARE @PostalCode VARCHAR(20);
        DECLARE @ExpiryDate VARCHAR(20);
        DECLARE @ContactName VARCHAR(200);
        DECLARE @ContactSurname VARCHAR(200);
        DECLARE @EmailAddress VARCHAR(200);
        DECLARE @UserID INT;
        DECLARE @RemainingDays VARCHAR(10);

        -- Get current notification details
        SELECT 
            @SupplierNumber = SupplierNumber,
            @LegalName = LegalName,
            @AddressLine1 = AddressLine1,
            @AddressLine2 = AddressLine2,
            @Country = Country,
            @Province = Province,
            @City = City,
            @Suburb = Suburb,
            @PostalCode = PostalCode,
            @ExpiryDate = CONVERT(VARCHAR, ExpiryDate, 106),
            @ContactName = ContactName,
            @ContactSurname = ContactSurname,
            @EmailAddress = EmailAddress,
            @UserID = UserID,
            @RemainingDays = CONVERT(VARCHAR, RemainingDays)
        FROM #notifications
        WHERE RowNumber = @index;

        -- Prepare email body
        DECLARE @body NVARCHAR(MAX) = '
        <table width="900" style="font-family:Verdana; font-size:10pt;">
            <tr>
                <td>
                    <div style="border-width:2px; border-color:gray; border-style:solid;">
                        <div style="margin:15px">
                            <br />
                            <div class="notification" style="background-color:#4CAF50;color:white;padding:10px;margin-bottom:20px;">
                                NOTIFICATION
                            </div>
                            <img src="https://secure.csd.gov.za/Images/CSD_Logo.png" style="max-width:300px;" />
                            <br /><br />
                            <div>
                                Dear ' + @ContactName + ' ' + @ContactSurname + '<br /><br />
                                <p>Proof of address (PoA) information submitted for <b>' + @LegalName + '</b> will expire on ' + @ExpiryDate + '. 
                                Expired PoA information will exclude you from the supplier search utilised by Organs of State.</p>
                                <p>The affected address is:<br />
                                ' + @AddressLine1 + '<br />' +
                                CASE WHEN @AddressLine2 IS NOT NULL AND @AddressLine2 <> '' 
                                    THEN @AddressLine2 + '<br />' ELSE '' END +
                                @Country + '<br />' +
                                CASE WHEN @Province IS NOT NULL AND @Province <> '' 
                                    THEN @Province + '<br />' ELSE '' END +
                                @City + '<br />' +
                                @Suburb + '<br />' +
                                @PostalCode + '</p>
                                <p>Please login to your CSD account to view more details about the status of address verification.</p>
                            </div>
                            <br />
                            <img src="https://secure.csd.gov.za/Images/emailfooter.png" width="900" />
                            <br />
                            <div style="background-color:#eeeded;padding:15px;margin-top:20px;">
                                <div style="text-align:right;margin-bottom:10px;">
                                    <b>FOR MORE INFORMATION:</b><br />
                                    Central Supplier Database Contact Centre<br />
                                    eMail: CSD@treasury.gov.za
                                </div>
                                <hr />
                                <p style="text-align:center;">
                                    <b>DISCLAIMER:</b> This email and its contents are subject to our email legal notice which can be viewed at 
                                    <a href="http://www.treasury.gov.za/Email_Disclaimer.html">email legal notice</a>
                                </p>
                                <p style="text-align:center;">
                                    If you did not intend to register on the CSD and would like to <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> 
                                    to CSD system generated emails, click on unsubscribe which will enable you to dis-associate yourself from a supplier or 
                                    Organ of State or to delete a supplier master from the CSD.
                                </p>
                            </div>
                        </div>
                    </div>
                </td>
            </tr>
        </table>';

        -- Prepare email subject
        DECLARE @subject NVARCHAR(MAX) = @SupplierNumber + ' - PoA expiration notification - ' + 
            FORMAT(GETDATE(), 'yyyy-MM-dd HH:mm:ss');

        -- Send email
        EXEC msdb.dbo.sp_send_dbmail 
            @profile_name = @email_profile_name,
            @recipients = @EmailAddress,
            @subject = @subject,
            @body = @body,
            @body_format = 'HTML';

        -- Add to user inbox if UserID exists
        IF @UserID IS NOT NULL
        BEGIN
            DECLARE @CommunicationTypeID INT = (
                SELECT TOP 1 t.CommunicationTypeID 
                FROM MDCommunicationType t 
                WHERE t.Code = '01'
            );
            DECLARE @CreatedDate DATETIME = GETDATE();
            DECLARE @UserInboxIDOut UNIQUEIDENTIFIER = NULL;

            EXEC AddUpdateUserInbox 
                @UserInboxID = NULL,
                @UserID = @UserID,
                @CommunicationTypeID = @CommunicationTypeID,
                @Email = @EmailAddress,
                @CellphoneNumber = '',
                @Body = @body,
                @IsRead = 0,
                @CreatedUserID = 0,
                @CreatedDate = @CreatedDate,
                @Subject = @subject,
                @UserInboxIDOut = @UserInboxIDOut;
        END;
    END;

    -- Cleanup
    DROP TABLE #notifications;
END;
GO
