USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RFQ_Job_StateManagementAndNofitication]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[RFQ_Job_StateManagementAndNofitication]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    
    BEGIN TRY
        DECLARE @BatchUserID INT,
                @ImageHtmlTag NVARCHAR(MAX),
                @CurrentDate DATETIME = GETDATE();

        -- Status configuration table
        DECLARE @Status TABLE (
            StatusName VARCHAR(50) PRIMARY KEY,
            StatusID INT,
            EventCode VARCHAR(65)
        );
			declare @SubmittedQuotationCount int = 0
        DECLARE @ListOfClosedRFQs TABLE (
           RFQID INT,
           EmailAddress NVARCHAR(255),
           SupplierNumber NVARCHAR(MAX),
           LegalName NVARCHAR(MAX),
           Title VARCHAR(255),
           GeneralInformation NVARCHAR(MAX),
           StartDate DATETIME, 
           ClosingDate DATETIME, 
           ValidityDate DATETIME NULL,
           OOSName NVARCHAR(255), 
           DateEmailSentOnOpen DATETIME,
           MDRFQAuthoriserStatusID INT NULL,
           CSDRFQCode UNIQUEIDENTIFIER,
           OOsRFQCode NVARCHAR(MAX),
           IsThereBriefingSession BIT 
        );

		declare @RFQLog as dbo.RFQLogTableType;
		declare @LinkRFQSupplierLog as dbo.LinkSupplierRFQLogType;
        DECLARE @RFQEmailData TABLE (
           RFQID INT,
           EmailAddress NVARCHAR(255),
           SupplierNumber NVARCHAR(MAX),
           LegalName NVARCHAR(MAX),
           Title VARCHAR(255),
           GeneralInformation NVARCHAR(MAX),
           StartDate DATETIME, 
           ClosingDate DATETIME, 
           ValidityDate DATETIME NULL,
           OOSName NVARCHAR(255), 
           DateEmailSentOnOpen DATETIME,
		   DateEmailSentOnClose DATETIME,
		   DateEmailSentOnCancel DATETIME,
           DateEmailSentOnAwarded DATETIME,
           DateEmailSentOnNotAwarded DATETIME,
           MDRFQAuthoriserStatusID INT NULL,
           CSDRFQCode UNIQUEIDENTIFIER,
           OOsRFQCode NVARCHAR(MAX),
           IsThereBriefingSession BIT,
           FirstName NVARCHAR(250),
           LastName NVARCHAR(250),
           EmailType NVARCHAR(250),
		   MDRFQStatusID int
        );

        -- 1. Initialize Status Configuration
        INSERT INTO @Status (StatusName, StatusID, EventCode)
        SELECT 
            Name,
            MDRFQStatusID,
            EventCode
        FROM MDRFQStatus;

        -- 2. Get Batch User
        SELECT @BatchUserID = UserID 
        FROM ContactDetails 
        WHERE Email = 'csd.rfqbatch@treasury.gov.za';

        -- Email Processing,RFQs to be sent emails
        ;WITH EmailData AS (
            SELECT 
                r.RFQID,
                s.SupplierNumber,
                s.EmailAddress,
                s.LegalName,
                r.Title,
                r.OOsRFQCode,
                r.StartDate,
                r.ClosingDate,
                r.ValidityDate,
           
                st.StatusName,
                st.EventCode,
				r.GeneralInformation,
				r.MDRFQAuthoriserStatusID,
				r.IsThereBriefingSession,
				md.Name as OOSName,
				r.CSDRFQCode,
                CASE 
                    WHEN r.MDRFQStatusID = 1 THEN 'CloseNotification'
                    WHEN r.MDRFQStatusID = 7 THEN 'OpenNotification'
                    WHEN r.MDRFQStatusID = 3 THEN 'CancelNotification'
                    WHEN r.MDRFQStatusID = 5 THEN 'AwardNotification'
                    WHEN r.MDRFQStatusID = 6 THEN 'NotAwardedNotification'
                END AS EmailType,
                s.DateEmailSentOnOpen,
                s.DateEmailSentOnClose,
                s.DateEmailSentOnCancel,
                s.DateEmailSentOnAwarded,
                s.DateEmailSentOnNotAwarded,
				s.Name as 'FirstName',  
                s.Surname as 'LastName',
				     r.MDRFQStatusID
            FROM RFQ r
            INNER JOIN LinkSupplierRFQ s ON r.RFQID = s.RFQID
			inner join [MDGovernmentType] md on r.OOSPublisherID= md.GovernmentTypeID
            INNER JOIN @Status st ON r.MDRFQStatusID = st.StatusID
			where r.MDRFQStatusID not in(2,4,8,9,10)
        )

        INSERT INTO @RFQEmailData --RFQs to be sent emails
        SELECT 
            RFQID,
            EmailAddress,
            SupplierNumber,
            LegalName,
            Title,
            GeneralInformation,
            StartDate,
            ClosingDate,
            ValidityDate,
            OOSName,
            DateEmailSentOnOpen,
			DateEmailSentOnClose,
            DateEmailSentOnCancel,
            DateEmailSentOnAwarded,
            DateEmailSentOnNotAwarded,
            MDRFQAuthoriserStatusID,
            CSDRFQCode,
            OOsRFQCode,
            IsThereBriefingSession,
            FirstName,
            LastName,
            EmailType,
			MDRFQStatusID
        FROM EmailData;
		
        --  Update Email Dates
        UPDATE ls
        SET 
            DateEmailSentOnOpen = CASE 
				WHEN e.StartDate < @CurrentDate 
				and ls.DateEmailSentOnOpen is null 
				and e.MDRFQStatusID=(SELECT StatusID FROM @Status WHERE StatusName = 'Authorised')
					THEN  @CurrentDate
				END,
			DateEmailSentOnClose = CASE 
				WHEN e.ClosingDate < @CurrentDate and ls.DateEmailSentOnClose is null 
				and e.MDRFQStatusID=(SELECT StatusID FROM @Status WHERE StatusName = 'Open')
					THEN  @CurrentDate
				END,
			DateEmailSentOnCancel = CASE 
				WHEN ls.DateEmailSentOnCancel is null 
				and  e.MDRFQStatusID= (SELECT StatusID FROM @Status WHERE StatusName = 'Cancelled')
					THEN  @CurrentDate
				END,
			DateEmailSentOnAwarded = CASE 
				WHEN e.ClosingDate < @CurrentDate 
				and  ls.DateEmailSentOnAwarded is null 
				and e.MDRFQAuthoriserStatusID IS NULL
				and ( e.MDRFQStatusID in ((SELECT StatusID FROM @Status WHERE StatusName = 'Open'), 
				(SELECT StatusID FROM @Status WHERE StatusName = 'Cancelled')))
				and
				0=( select count(l.SupplierNumber)
					from LinkSupplierRFQ l 
					inner join RFQ r on l.RFQID = r.RFQID
					where l.RFQID = e.RFQID
					and l.MDRFQItemDetailQuotationStatusID = 2)

					THEN  @CurrentDate
				END,
			DateEmailSentOnNotAwarded = CASE 
				WHEN ls.DateEmailSentOnNotAwarded is null 
				and ls.DateEmailSentOnAwarded is null 
				and e.MDRFQAuthoriserStatusID IS NULL 
				and @CurrentDate > e.ValidityDate
					THEN  @CurrentDate
				END
		OUTPUT
				inserted.LinkSupplierRFQID,
				inserted.RFQID,
				inserted.MasterSupplierIdentificationID,
				inserted.MDSupplierRFQStatusID,
				inserted.CreatedUserID,
				inserted.CreatedDate,
				inserted.EditUserID,
				inserted.EditDate,
				inserted.Deleted,
				inserted.SearchUserID,
				inserted.RowNumber,
				inserted.SearchDateTime,
				inserted.SupplierNumber,
				inserted.LegalName,
				inserted.TradingName,
				inserted.Name,
				inserted.Surname,
				inserted.EmailAddress,
				inserted.CellphoneNumber,
				inserted.Awarded,
				inserted.PriceQuoted,
				inserted.Awarded,
				inserted.RespondToThisRFQ,
				inserted.Viewed,
				inserted.ReasonForNoResponseID,
				inserted.ResponseReceived
			INTO @LinkRFQSupplierLog
        FROM LinkSupplierRFQ ls
        INNER JOIN @RFQEmailData e 
            ON ls.RFQID = e.RFQID 
            AND ls.SupplierNumber = e.SupplierNumber
        WHERE 
            (e.EmailType = 'OpenNotification' AND e.DateEmailSentOnOpen IS NULL) OR
            (e.EmailType = 'CloseNotification' AND e.DateEmailSentOnClose IS NULL) OR
            (e.EmailType = 'CancelNotification' AND e.DateEmailSentOnCancel IS NULL) OR
            (e.EmailType = 'AwardNotification' AND e.DateEmailSentOnAwarded IS NULL) OR
            (e.EmailType = 'NotAwardedNotification' AND e.DateEmailSentOnNotAwarded IS NULL);
	

		-- Update RFQ Supplier Quotation status--------
        UPDATE lsq
        SET 
			MDRFQItemDetailQuotationStatusID= case 
				WHEN e.ClosingDate < @CurrentDate and lsq.MDRFQItemDetailQuotationStatusID = 1 
					and e.MDRFQStatusID=(SELECT StatusID FROM @Status WHERE StatusName = 'Open')
					THEN 4
				END
        FROM LinkRFQSupplierItemDetail lsq
        INNER JOIN @RFQEmailData e 
            ON lsq.RFQID = e.RFQID 
            AND lsq.SupplierNumber = e.SupplierNumber;

        -- Update RFQ Statuses
        UPDATE r SET
            MDRFQStatusID = CASE
                WHEN r.MDRFQStatusID = s_auth.StatusID  -- open rfq
                    AND r.StartDate < @CurrentDate
					THEN s_open.StatusID 
                WHEN r.ClosingDate < @CurrentDate --- close rfq
					and r.MDRFQStatusID = s_open.StatusID
					THEN s_closed.StatusID
				WHEN r.MDRFQAuthoriserStatusID IS NULL -- close rfq
					and r.ClosingDate < @CurrentDate 
					and  r.MDRFQStatusID = s_cancelled.StatusID  
                    THEN s_closed.StatusID 
            END,
			MDRFQAuthoriserStatusID=case  
					WHEN r.MDRFQStatusID=s_notaward.StatusID 
					and r.ValidityDate < @CurrentDate 
					and r.MDRFQAuthoriserStatusID IS NULL
						THEN (select top 1 MDRFQAuthoriserStatusID from dbo.MDRFQAuthoriserStatus where EventCode = 'Not_Awarded_Not_Authorised') --- Not awarded
					WHEN  r.MDRFQStatusID=s_cancelled.StatusID 
					and r.MDRFQAuthoriserStatusID IS NULL 
					and r.ValidityDate < @CurrentDate
						THEN (select top 1 MDRFQAuthoriserStatusID from dbo.MDRFQAuthoriserStatus where EventCode = 'Cancellation_Not_Authorised') -- Cancelled
					WHEN  r.MDRFQStatusID=s_award.StatusID 
					and r.MDRFQAuthoriserStatusID IS NULL 
					and r.ValidityDate < @CurrentDate
						THEN (select top 1 MDRFQAuthoriserStatusID from dbo.MDRFQAuthoriserStatus where EventCode = 'Award_Not_Authorised')-- Award Not Authorised
                END,
            MDRFQCancellationReasonID = CASE --reason for cancellation
                WHEN r.MDRFQStatusID=s_notaward.StatusID and r.ValidityDate < @CurrentDate and r.MDRFQAuthoriserStatusID IS NULL 
						THEN 5
            END,
			MDRFQItemDetailQuotationStatusID= case 
				WHEN r.ClosingDate < @CurrentDate --- close rfq
					and r.MDRFQStatusID = s_open.StatusID THEN 4
			END,
            AuthorisedBy = CASE --	Authoriser
                WHEN r.MDRFQStatusID = s_award.StatusID AND r.ValidityDate < @CurrentDate
					THEN @BatchUserID
				WHEN r.MDRFQStatusID = s_notaward.StatusID AND r.ValidityDate < @CurrentDate
					THEN @BatchUserID
				WHEN r.MDRFQStatusID = s_cancelled.StatusID AND r.ValidityDate < @CurrentDate
					THEN @BatchUserID
            END,
            AuthorisedDate = CASE   --- Authorise Date
                WHEN r.MDRFQStatusID = s_award.StatusID AND r.ValidityDate < @CurrentDate 
						THEN @CurrentDate
				 WHEN r.MDRFQStatusID = s_notaward.StatusID AND r.ValidityDate < @CurrentDate 
						THEN @CurrentDate
				 WHEN r.MDRFQStatusID = s_cancelled.StatusID AND r.ValidityDate < @CurrentDate 
						THEN @CurrentDate
            END,
			IsOpen= case
				WHEN r.MDRFQStatusID = s_auth.StatusID  -- open rfq
                    AND r.StartDate < @CurrentDate
					THEN 1
				END,
            EditDate = @CurrentDate,
            EditUserID = @BatchUserID
		OUTPUT 
			inserted.RFQID,
			inserted.OOSPublisherID,
			inserted.OOsRFQCode,
			inserted.CSDRFQCode,
			inserted.Title,                                                                                                                 
			inserted.RFQDistributorUserID,
			inserted.GeneralInformation,
			inserted.StartDate,
			inserted.ClosingDate,
			inserted.CreatedUserID,
			inserted.CreatedDate,
			inserted.EditUserID,
			inserted.EditDate,
			inserted.Deleted,
			inserted.EnquiryEmail,
			inserted.MDRFQStatusID,
			inserted.MDRFQCancellationReasonID,
			lrCount.InvitedSupplierCount,
			fileCount.RFQFilesCount,
			inserted.ValidityDate,
			inserted.MDRFQAuthoriserStatusID,
			inserted.AuthorisedBy,
			inserted.AuthorisedDate
		INTO @RFQLog

        FROM RFQ r
        CROSS JOIN (SELECT StatusID FROM @Status WHERE StatusName = 'Authorised') s_auth
        CROSS JOIN (SELECT StatusID FROM @Status WHERE StatusName = 'Open') s_open
        CROSS JOIN (SELECT StatusID FROM @Status WHERE StatusName = 'Closed') s_closed
        CROSS JOIN (SELECT StatusID FROM @Status WHERE StatusName = 'Awarded') s_award
        CROSS JOIN (SELECT StatusID FROM @Status WHERE StatusName = 'Cancelled') s_cancelled  
        CROSS JOIN (SELECT StatusID FROM @Status WHERE StatusName = 'Not Awarded') s_notaward
		outer apply (
			SELECT TOP 1 MDRFQAuthoriserStatusID
			FROM dbo.MDRFQAuthoriserStatus
			WHERE EventCode = 'Not_Awarded_Not_Authorised'
		) naa
		outer apply (
			SELECT TOP 1 MDRFQAuthoriserStatusID
			FROM dbo.MDRFQAuthoriserStatus
			WHERE EventCode = 'Cancellation_Not_Authorised'
		)cma
		outer apply (
			SELECT TOP 1 MDRFQAuthoriserStatusID
			FROM dbo.MDRFQAuthoriserStatus
			WHERE EventCode = 'Award_Not_Authorised'
		) ana
		outer apply (
			SELECT COUNT(*) AS InvitedSupplierCount
			FROM dbo.LinkSupplierRFQ lr
			WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)
		) lrCount
		outer apply(
			SELECT COUNT(*) AS RFQFilesCount
			FROM dbo.RFQFile f
			WHERE f.RFQID = r.RFQID AND f.Deleted = 0
		) fileCount
         WHERE r.MDRFQStatusID not in (SELECT StatusID FROM @Status WHERE StatusName in('Closed','Created','Draft','Rejected','Revised'));

		exec dbo.InsertRFQLogBatch  @RFQLogData=@RFQLog;

        --  Generate Email Content
        DECLARE @bodyResults NVARCHAR(MAX);
        ;WITH EmailContent AS (
            SELECT distinct
                e.EmailAddress,
                e.EmailType,
                Subject = CASE e.EmailType
                    WHEN 'OpenNotification' THEN CONCAT('RFQ Open: ', e.OOsRFQCode)
                    WHEN 'CloseNotification' THEN CONCAT('RFQ Closed: ', e.OOsRFQCode)
                    WHEN 'CancelNotification' THEN CONCAT('RFQ Cancelled: ', e.OOsRFQCode)
                    WHEN 'AwardNotification' THEN CONCAT('RFQ Awarded: ', e.OOsRFQCode)
                    WHEN 'NotAwardedNotification' THEN CONCAT('RFQ Not Awarded: ', e.OOsRFQCode)
                END,
                Body = CAST(
                    CASE e.EmailType
                        WHEN 'OpenNotification' THEN
                            dbo.RFQ_EMAIL_INVITATION_CONTENT_FUNC(
                                e.LegalName,
                                e.OOsRFQCode,
                                e.Title,
                                e.GeneralInformation,
                                e.OOSName, 
                                e.StartDate,
                                e.ClosingDate,
                                e.ValidityDate,
                                e.FirstName,
                                e.LastName,
                                 e.IsThereBriefingSession,
                                'OpenNotification'
                            )
                        WHEN 'NotAwardedNotification' THEN
                            dbo.RFQ_EMAIL_INVITATION_CONTENT_FUNC(
                                e.LegalName,
                                e.OOsRFQCode,
                                e.Title,
                                e.GeneralInformation,
                                e.OOSName, 
                                e.StartDate,
                                e.ClosingDate,
                                e.ValidityDate,
                                e.FirstName,
                                e.LastName,
                                e.IsThereBriefingSession,
                                'NotAwardedNotification'
                            )
                    END AS NVARCHAR(MAX))
            FROM @RFQEmailData e  
			join LinkSupplierRFQ lsr
			on e.rfqid=lsr.rfqid
            WHERE @CurrentDate in(lsr.DateEmailSentOnAwarded,lsr.DateEmailSentOnCancel,lsr.DateEmailSentOnOpen,lsr.DateEmailSentOnClose,lsr.DateEmailSentOnNotAwarded) --and

        )
		
		-- insert into the email table
        INSERT INTO EmailQueue (Recipient, Subject, Body)
        SELECT 
            EmailAddress,
            Subject,
            Body
        FROM EmailContent where Subject is not null and Body is not null;

		--  Process Supplier Notifications 
        ;WITH RFQData AS (
            SELECT 
                s.RFQID, 
                d.EmailAddress, 
                d.SupplierNumber, 
                d.LegalName, 
                s.Title,
                s.GeneralInformation, 
                s.StartDate, 
                s.ClosingDate, 
                s.ValidityDate,
                md.Name AS OOSName, 
                d.DateEmailSentOnOpen, 
                s.MDRFQAuthoriserStatusID,
                s.CSDRFQCode, 
                s.OOsRFQCode, 
                s.IsThereBriefingSession
            FROM RFQ s
            INNER JOIN LinkSupplierRFQ d ON d.RFQID = s.RFQID
            INNER JOIN MDGovernmentType md ON s.OOSPublisherID = md.GovernmentTypeID
            WHERE s.MDRFQStatusID not in(2,4,8,9,10)
        )
        INSERT INTO @ListOfClosedRFQs
        SELECT * FROM RFQData;

		        -- Insert Invitation Records
        INSERT INTO LinkRFQInvitationRecipient (RFQID, MasterContactID, EditDate, SupplierNumber)
        SELECT 
            r.RFQID,
            c.MasterContactID,
            @CurrentDate,
            r.SupplierNumber
        FROM @ListOfClosedRFQs r
        INNER JOIN MasterContact c ON c.EmailAddress = r.EmailAddress
        WHERE r.StartDate < @CurrentDate
            AND r.DateEmailSentOnOpen IS NULL;
		
    END TRY
    BEGIN CATCH

        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END
GO
