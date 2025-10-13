USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RFQ_Job_StateManagementAndNofitication_V2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[RFQ_Job_StateManagementAndNofitication_V2]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
    
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    
    BEGIN TRY
        DECLARE @BatchSize INT = 1000,
				@BatchUserID INT,
                @CurrentDate DATETIME = GETDATE(),
                @ProcessedCount INT = 0,
                @TotalRFQs INT,
                @BatchID INT = 1,
                @ErrorMsg NVARCHAR(MAX);

        -- Get total RFQs to process
        SELECT @TotalRFQs = COUNT(*) 
        FROM RFQ 
        WHERE MDRFQStatusID NOT IN (2,4,8,9,10);


        -- Logging start of procedure
        PRINT 'Starting RFQ Job procedure. Total RFQs to process: ' + CAST(@TotalRFQs AS VARCHAR);

        -- Get Batch User
        SELECT @BatchUserID = UserID 
        FROM ContactDetails 
        WHERE Email = 'csd.rfqbatch@treasury.gov.za';

        IF @BatchUserID IS NULL
        BEGIN
            SET @ErrorMsg = 'Batch user not found. Cannot proceed.';
            RAISERROR(@ErrorMsg, 16, 1);
            RETURN;
        END;

        -- Create temporary status reference table - persists throughout the procedure
        CREATE TABLE #StatusConfig (
            StatusName VARCHAR(50) PRIMARY KEY,
            StatusID INT,
            EventCode VARCHAR(65)
        );

        -- Initialize Status Configuration
        INSERT INTO #StatusConfig (StatusName, StatusID, EventCode)
        SELECT 
            Name,
            MDRFQStatusID,
            EventCode
        FROM MDRFQStatus;

        -- Store commonly used status IDs in variables for better readability and performance
        DECLARE @StatusAuthorised INT = (SELECT StatusID FROM #StatusConfig WHERE StatusName = 'Authorised');
        DECLARE @StatusOpen INT = (SELECT StatusID FROM #StatusConfig WHERE StatusName = 'Open');
        DECLARE @StatusClosed INT = (SELECT StatusID FROM #StatusConfig WHERE StatusName = 'Closed');
        DECLARE @StatusAwarded INT = (SELECT StatusID FROM #StatusConfig WHERE StatusName = 'Awarded');
        DECLARE @StatusCancelled INT = (SELECT StatusID FROM #StatusConfig WHERE StatusName = 'Cancelled');
        DECLARE @StatusNotAwarded INT = (SELECT StatusID FROM #StatusConfig WHERE StatusName = 'Not Awarded');
        -- Store commonly used authoriser status IDs
        DECLARE @NotAwardedNotAuthorised INT = (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Not_Awarded_Not_Authorised');
        DECLARE @CancellationNotAuthorised INT = (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Cancellation_Not_Authorised');
        DECLARE @AwardNotAuthorised INT = (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Award_Not_Authorised');

        -- Process RFQs in batches
        WHILE @ProcessedCount < @TotalRFQs
        BEGIN
            PRINT 'Processing batch ' + CAST(@BatchID AS VARCHAR) + ' starting at offset ' + CAST(@ProcessedCount AS VARCHAR);
            
            -- Create batch temporary tables
            CREATE TABLE #RFQBatch (
                	[RFQID] [int]  NOT NULL primary key,
				[OOSPublisherID] [int] NOT NULL,
				[OOsRFQCode] [varchar](500) NULL,
				[CSDRFQCode] [uniqueidentifier] NOT NULL,
				[Title] [varchar](225) NULL,
				[RFQDistributorUserID] [int] NOT NULL,
				[GeneralInformation] [varchar](500) NULL,
				[StartDate] [datetime] NULL,
				[ClosingDate] [datetime] NULL,
				[CreatedDate] [datetime] NOT NULL,
				[EditUserID] [int] NOT NULL,
				[EditDate] [datetime] NOT NULL,
				[Deleted] [bit] NOT NULL,
				[CreatedUserID] [int] NULL,
				[EnquiryEmail] [varchar](255) NULL,
				[MDRFQStatusID] [int] NULL,
				[MDRFQCancellationReasonID] [int] NULL,
				[ValidityDate] [datetime] NULL,
				[SendNotification] [bit] NULL,
				[AwardDate] [datetime] NULL,
				[MDRFQAuthoriserStatusID] [int] NULL,
				[AuthorisedBy] [int] NULL,
				[AuthorisedDate] [datetime] NULL,
				[MDRFQItemDetailQuotationStatusID] [int] NULL,
				[PreferentialPointsID] [int] NULL,
				[IndirectPossibleCollusionChecked] [bit] NULL,
				[IndirectPossibleCollusionLastCheckedDate] [datetime] NULL,
				[IsThereBriefingSession] [bit] NULL,
				[IsBriefingSessionCompulsory] [bit] NULL,
				[BriefingSessionDateTime] [datetime] NULL,
				[BriefingSessionVenueLink] [varchar](500) NULL,
				[ResendInvitationCounter] [int] NULL,
				[ResendInvitationFirstDateTime] [datetime] NULL,
				[ResendInvitationLastDateTime] [datetime] NULL,
				[ResendInvitationCreatedFirstByUserID] [int] NULL,
				[ResendInvitationCreatedLastByUserID] [int] NULL,
				[DateForClarification] [datetime] NULL,
				[IsOpen] [bit] NULL
            );
            
            CREATE TABLE #RFQEmailData (
                RFQID INT,
                EmailAddress NVARCHAR(255),
                SupplierNumber NVARCHAR(255),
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
                OOsRFQCode NVARCHAR(255),
                IsThereBriefingSession BIT,
                FirstName NVARCHAR(250),
                LastName NVARCHAR(250),
                EmailType NVARCHAR(250),
                MDRFQStatusID INT,
                PRIMARY KEY (RFQID, SupplierNumber)
            );

			CREATE NONCLUSTERED INDEX IX_RFQEmailData_EmailType ON #RFQEmailData(EmailType);
			CREATE NONCLUSTERED INDEX IX_RFQEmailData_EmailAddress ON #RFQEmailData(EmailAddress);
			CREATE NONCLUSTERED INDEX IX_RFQEmailData_MDRFQStatusID ON #RFQEmailData(MDRFQStatusID);

            CREATE TABLE #RFQLog (
                [RFQID] [int] NOT NULL,
				[OOSPublisherID] [int] NOT NULL,
				[OOsRFQCode] [varchar](500) NULL,
				[CSDRFQCode] [uniqueidentifier] NOT NULL,
				[Title] [varchar](225) NULL,
				[RFQDistributorUserID] [int] NOT NULL,
				[GeneralInformation] [varchar](500) NULL,
				[StartDate] [datetime] NULL,
				[ClosingDate] [datetime] NULL,
				[CreatedDate] [datetime] NOT NULL,
				[EditUserID] [int] NOT NULL,
				[EditDate] [datetime] NOT NULL,
				[Deleted] [bit] NOT NULL,
				[CreatedUserID] [int] NULL,
				[EnquiryEmail] [varchar](255) NULL,
				[MDRFQStatusID] [int] NULL,
				[MDRFQCancellationReasonID] [int] NULL,
				[InvitedSupplierCount] [int] NULL,
				[RFQFilesCount] [int] NULL,
				[ValidityDate] [datetime] NULL,
				[MDRFQAuthoriserStatusID] [int] NULL,
				[AuthorisedBy] [int] NULL,
				[AuthorisedDate] [datetime] NULL,
				[PreferentialPointsID] [int] NULL,
				[IsThereBriefingSession] [bit] NULL,
				[IsBriefingSessionCompulsory] [bit] NULL,
				[BriefingSessionDateTime] [datetime] NULL,
				[BriefingSessionVenueLink] [varchar](500) NULL,
				[ResendInvitationCounter] [int] NULL,
				[ResendInvitationFirstDateTime] [datetime] NULL,
				[ResendInvitationLastDateTime] [datetime] NULL,
				[ResendInvitationCreatedFirstByUserID] [int] NULL,
				[ResendInvitationCreatedLastByUserID] [int] NULL
            );
            
            CREATE TABLE #LinkRFQSupplierLog (
                LinkSupplierRFQID INT NOT NULL,
				RFQID INT NOT NULL,
				MasterSupplierIdentificationID INT NOT NULL,
				MDSupplierRFQStatusID INT NOT NULL,
				CreatedUserID INT NOT NULL,
				CreatedDate DATETIME NOT NULL,
				EditUserID INT NOT NULL,
				EditDate DATETIME NOT NULL,
				Deleted BIT NOT NULL,
				SearchUserID INT NOT NULL,
				RowNumber BIGINT NOT NULL,
				SearchDateTime DATETIME NOT NULL,
				SupplierNumber VARCHAR(20) NOT NULL,
				LegalName VARCHAR(500) NULL,
				TradingName VARCHAR(500) NULL,
				Name VARCHAR(150) NULL,
				Surname VARCHAR(150) NULL,
				EmailAddress VARCHAR(150) NULL,
				CellphoneNumber VARCHAR(30) NULL,
				Awarded BIT NULL,
				PriceQuoted DECIMAL(18, 2) NULL,
				RFQAwarded BIT NULL,
				RespondToThisRFQ BIT NULL,
				Viewed BIT NULL,
				ReasonForNoResponseID INT NULL,
				ResponseReceived BIT NULL
            );

            -- Fetch the current batch of RFQs
            INSERT INTO #RFQBatch (
				[RFQID],
				[OOSPublisherID],
				[OOsRFQCode],
				[CSDRFQCode] ,
				[Title],
				[RFQDistributorUserID] ,
				[GeneralInformation] ,
				[StartDate] ,
				[ClosingDate] ,
				[CreatedDate],
				[EditUserID] ,
				[EditDate]  ,
				[Deleted]  ,
				[CreatedUserID] ,
				[EnquiryEmail] ,
				[MDRFQStatusID] ,
				[MDRFQCancellationReasonID] ,
				[ValidityDate] ,
				[SendNotification] ,
				[AwardDate] ,
				[MDRFQAuthoriserStatusID] ,
				[AuthorisedBy] ,
				[AuthorisedDate] ,
				[MDRFQItemDetailQuotationStatusID] ,
				[PreferentialPointsID] ,
				[IndirectPossibleCollusionChecked] ,
				[IndirectPossibleCollusionLastCheckedDate] ,
				[IsThereBriefingSession] ,
				[IsBriefingSessionCompulsory] ,
				[BriefingSessionDateTime] ,
				[BriefingSessionVenueLink] ,
				[ResendInvitationCounter] ,
				[ResendInvitationFirstDateTime] ,
				[ResendInvitationLastDateTime],
				[ResendInvitationCreatedFirstByUserID] ,
				[ResendInvitationCreatedLastByUserID] ,
				DateForClarification ,
				IsOpen  
			)
			SELECT 
				RFQID,
				OOSPublisherID,
				OOsRFQCode,
				CSDRFQCode ,
				Title,
				RFQDistributorUserID ,
				GeneralInformation ,
				StartDate ,
				ClosingDate ,
				CreatedDate,
				EditUserID ,
				EditDate  ,
				Deleted  ,
				CreatedUserID ,
				EnquiryEmail ,
				MDRFQStatusID ,
				MDRFQCancellationReasonID ,
				ValidityDate ,
				SendNotification ,
				AwardDate ,
				MDRFQAuthoriserStatusID ,
				AuthorisedBy ,
				AuthorisedDate ,
				MDRFQItemDetailQuotationStatusID ,
				PreferentialPointsID ,
				IndirectPossibleCollusionChecked ,
				IndirectPossibleCollusionLastCheckedDate ,
				IsThereBriefingSession ,
				IsBriefingSessionCompulsory ,
				BriefingSessionDateTime ,
				BriefingSessionVenueLink ,
				ResendInvitationCounter ,
				ResendInvitationFirstDateTime ,
				ResendInvitationLastDateTime,
				ResendInvitationCreatedFirstByUserID ,
				ResendInvitationCreatedLastByUserID ,
				DateForClarification ,
				IsOpen  
			FROM RFQ
			WHERE MDRFQStatusID NOT IN (2,4,8,9,10)
			ORDER BY RFQID
			OFFSET @ProcessedCount ROWS
			FETCH NEXT @BatchSize ROWS ONLY;

            DECLARE @CurrentBatchSize INT = @@ROWCOUNT;
            
            IF @CurrentBatchSize = 0
            BEGIN
                -- No more RFQs to process
                BREAK;
            END;

            -- Begin transaction for this batch
            BEGIN TRANSACTION;
            
            -- Calculate email data for the current batch
            INSERT INTO #RFQEmailData
            SELECT 
                r.RFQID,
                s.EmailAddress,
                s.SupplierNumber,
                s.LegalName,
                r.Title,
                r.GeneralInformation,
                r.StartDate,
                r.ClosingDate,
                r.ValidityDate,
                md.Name as OOSName,
                s.DateEmailSentOnOpen,
                s.DateEmailSentOnClose,
                s.DateEmailSentOnCancel,
                s.DateEmailSentOnAwarded,
                s.DateEmailSentOnNotAwarded,
                r.MDRFQAuthoriserStatusID,
                r.CSDRFQCode,
                r.OOsRFQCode,
                r.IsThereBriefingSession,
                s.Name as 'FirstName',  
                s.Surname as 'LastName',
                CASE 
                    WHEN r.MDRFQStatusID = @StatusOpen THEN 'CloseNotification'
                    WHEN r.MDRFQStatusID = @StatusAuthorised THEN 'OpenNotification'
                    WHEN r.MDRFQStatusID = @StatusCancelled THEN 'CancelNotification'
                    WHEN r.MDRFQStatusID = @StatusAwarded THEN 'AwardNotification'
                    WHEN r.MDRFQStatusID = @StatusNotAwarded THEN 'NotAwardedNotification'
                END AS EmailType,
                r.MDRFQStatusID
            FROM #RFQBatch r
            INNER JOIN LinkSupplierRFQ s ON r.RFQID = s.RFQID
            INNER JOIN MDGovernmentType md ON r.OOSPublisherID = md.GovernmentTypeID;

            -- Update Email Dates in LinkSupplierRFQ
		
          UPDATE ls
			SET 
				DateEmailSentOnOpen = CASE 
					WHEN e.StartDate < @CurrentDate 
					AND ls.DateEmailSentOnOpen IS NULL 
					AND e.MDRFQStatusID = @StatusAuthorised
						THEN @CurrentDate
					ELSE ls.DateEmailSentOnOpen  
				END,
				DateEmailSentOnClose = CASE 
					WHEN e.ClosingDate < @CurrentDate 
					AND ls.DateEmailSentOnClose IS NULL 
					AND e.MDRFQStatusID = @StatusOpen
						THEN @CurrentDate
					ELSE ls.DateEmailSentOnClose  
				END,
				DateEmailSentOnCancel = CASE 
					WHEN ls.DateEmailSentOnCancel IS NULL 
					AND e.MDRFQStatusID = @StatusCancelled
						THEN @CurrentDate
					ELSE ls.DateEmailSentOnCancel  
				END,
				DateEmailSentOnAwarded = CASE 
					WHEN e.ClosingDate < @CurrentDate 
					AND ls.DateEmailSentOnAwarded IS NULL 
					AND e.MDRFQAuthoriserStatusID IS NULL
					AND e.MDRFQStatusID IN (@StatusOpen, @StatusCancelled)
					AND 0 = (
						SELECT COUNT(l.SupplierNumber)
						FROM LinkSupplierRFQ l 
						INNER JOIN RFQ r ON l.RFQID = r.RFQID
						WHERE l.RFQID = e.RFQID
						AND l.MDRFQItemDetailQuotationStatusID = 2
					)
						THEN @CurrentDate
					ELSE ls.DateEmailSentOnAwarded  
				END,
				DateEmailSentOnNotAwarded = CASE 
					WHEN ls.DateEmailSentOnNotAwarded IS NULL 
					AND ls.DateEmailSentOnAwarded IS NULL 
					AND e.MDRFQAuthoriserStatusID IS NULL 
					AND @CurrentDate > e.ValidityDate
						THEN @CurrentDate
					ELSE ls.DateEmailSentOnNotAwarded 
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
            INTO #LinkRFQSupplierLog
            FROM LinkSupplierRFQ ls
            INNER JOIN #RFQEmailData e 
                ON ls.RFQID = e.RFQID 
                AND ls.SupplierNumber = e.SupplierNumber
            WHERE 
                (e.EmailType = 'OpenNotification' AND (ls.DateEmailSentOnOpen IS NULL OR e.StartDate < @CurrentDate)) OR
                (e.EmailType = 'CloseNotification' AND (ls.DateEmailSentOnClose IS NULL OR e.ClosingDate < @CurrentDate)) OR
                (e.EmailType = 'CancelNotification' AND ls.DateEmailSentOnCancel IS NULL) OR
                (e.EmailType = 'AwardNotification' AND ls.DateEmailSentOnAwarded IS NULL) OR
                (e.EmailType = 'NotAwardedNotification' AND ls.DateEmailSentOnNotAwarded IS NULL);

            -- Update RFQ Supplier Quotation status
            UPDATE lsq
            SET 
                MDRFQItemDetailQuotationStatusID = CASE 
                    WHEN e.ClosingDate < @CurrentDate 
                    AND lsq.MDRFQItemDetailQuotationStatusID = 1 
                    AND e.MDRFQStatusID = @StatusOpen
                        THEN 4
                    ELSE lsq.MDRFQItemDetailQuotationStatusID
                END
            FROM LinkRFQSupplierItemDetail lsq
            INNER JOIN #RFQEmailData e 
                ON lsq.RFQID = e.RFQID 
                AND lsq.SupplierNumber = e.SupplierNumber
            WHERE e.ClosingDate < @CurrentDate 
                AND lsq.MDRFQItemDetailQuotationStatusID = 1 
                AND e.MDRFQStatusID = @StatusOpen;

            -- Pre-calculate invited supplier counts and file counts
            CREATE TABLE #RFQCounts (
                RFQID INT PRIMARY KEY,
                InvitedSupplierCount INT,
                RFQFilesCount INT
            );
            
            INSERT INTO #RFQCounts (RFQID, InvitedSupplierCount, RFQFilesCount)
            SELECT 
                r.RFQID,
                COUNT(DISTINCT CASE WHEN lr.UnInvited = 0 OR lr.UnInvited IS NULL THEN lr.SupplierNumber END) AS InvitedSupplierCount,
                COUNT(DISTINCT CASE WHEN f.Deleted = 0 THEN f.RFQFileID END) AS RFQFilesCount
            FROM #RFQBatch r
            LEFT JOIN LinkSupplierRFQ lr ON r.RFQID = lr.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)
            LEFT JOIN RFQFile f ON r.RFQID = f.RFQID AND f.Deleted = 0
            GROUP BY r.RFQID;


           UPDATE r_actual
			SET
				MDRFQStatusID = CASE
					WHEN r_temp.MDRFQStatusID = 7 AND r_temp.StartDate < @CurrentDate
						THEN 1 -- open
					WHEN r_temp.MDRFQAuthoriserStatusID IS NULL AND r_temp.ValidityDate < @CurrentDate 
						AND r_temp.MDRFQStatusID = @StatusAwarded
						THEN 6 -- not awarded
					WHEN r_temp.ClosingDate < @CurrentDate AND r_temp.MDRFQStatusID = 1
						THEN 4 -- close
					WHEN r_temp.MDRFQAuthoriserStatusID IS NULL AND r_temp.ClosingDate < @CurrentDate 
						AND r_temp.MDRFQStatusID = @StatusCancelled  
						THEN 4 -- close
					WHEN NOT EXISTS(Select b.RFQID from LinkSupplierRFQ b  where b.RFQID = r_temp.RFQID and b.MDRFQItemDetailQuotationStatusID = 2)
						THEN 6 -- not awarded
					ELSE r_temp.MDRFQStatusID
				END,
				MDRFQAuthoriserStatusID = CASE  
					WHEN r_temp.MDRFQStatusID = @StatusNotAwarded 
						AND r_temp.ValidityDate < @CurrentDate 
						AND r_temp.MDRFQAuthoriserStatusID IS NULL
						THEN @NotAwardedNotAuthorised
					WHEN r_temp.MDRFQStatusID = @StatusCancelled 
						AND r_temp.MDRFQAuthoriserStatusID IS NULL 
						AND r_temp.ValidityDate < @CurrentDate
						THEN @CancellationNotAuthorised
					WHEN r_temp.MDRFQStatusID = @StatusAwarded 
						AND r_temp.MDRFQAuthoriserStatusID IS NULL 
						AND r_temp.ValidityDate < @CurrentDate
						THEN @AwardNotAuthorised
					WHEN NOT EXISTS(Select c.RFQID from LinkSupplierRFQ c  where c.RFQID = r_temp.RFQID and c.MDRFQItemDetailQuotationStatusID = 2)
						THEN 5 
					ELSE r_temp.MDRFQAuthoriserStatusID
				END,
				MDRFQCancellationReasonID = CASE
					WHEN r_temp.MDRFQStatusID = @StatusNotAwarded 
						AND r_temp.ValidityDate < @CurrentDate 
						AND r_temp.MDRFQAuthoriserStatusID IS NULL 
						THEN 5
					WHEN NOT EXISTS(Select a.RFQID from LinkSupplierRFQ a  where a.RFQID = r_temp.RFQID and a.MDRFQItemDetailQuotationStatusID = 2)
						THEN 3
					ELSE r_temp.MDRFQCancellationReasonID
				END,
				MDRFQItemDetailQuotationStatusID = CASE 
					WHEN r_temp.ClosingDate < @CurrentDate AND r_temp.MDRFQStatusID = @StatusOpen 
						THEN 4
					ELSE r_temp.MDRFQItemDetailQuotationStatusID
				END,
				AuthorisedBy = CASE
					WHEN r_temp.MDRFQStatusID IN (@StatusAwarded, @StatusNotAwarded, @StatusCancelled) 
						AND r_temp.ValidityDate < @CurrentDate
						THEN @BatchUserID
					ELSE r_temp.AuthorisedBy
				END,
				AuthorisedDate = CASE   
					WHEN r_temp.MDRFQStatusID IN (@StatusAwarded, @StatusNotAwarded, @StatusCancelled) 
						AND r_temp.ValidityDate < @CurrentDate 
						THEN @CurrentDate
					ELSE r_temp.AuthorisedDate
				END,
				IsOpen = CASE
					WHEN r_temp.MDRFQStatusID = @StatusAuthorised AND r_temp.StartDate < @CurrentDate
						THEN 1
					ELSE r_temp.IsOpen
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
				inserted.CreatedDate,
				inserted.EditUserID,
				inserted.EditDate,
				inserted.Deleted,
				inserted.CreatedUserID,
				inserted.EnquiryEmail,
				inserted.MDRFQStatusID,
				inserted.MDRFQCancellationReasonID,
				c.InvitedSupplierCount,
				c.RFQFilesCount,
				inserted.ValidityDate,
				inserted.MDRFQAuthoriserStatusID,
				inserted.AuthorisedBy,
				inserted.AuthorisedDate,
				inserted.PreferentialPointsID,
				inserted.IsThereBriefingSession,
				inserted.IsBriefingSessionCompulsory,
				inserted.BriefingSessionDateTime,
				inserted.BriefingSessionVenueLink,
				inserted.ResendInvitationCounter,
				inserted.ResendInvitationFirstDateTime,
				inserted.ResendInvitationLastDateTime,
				inserted.ResendInvitationCreatedFirstByUserID,
				inserted.ResendInvitationCreatedLastByUserID
			INTO #RFQLog
			FROM RFQ r_actual
			JOIN #RFQBatch r_temp ON r_actual.RFQID = r_temp.RFQID
			JOIN #RFQCounts c ON r_temp.RFQID = c.RFQID;


            -- Generate Email Content and Queue Emails
            INSERT INTO EmailQueue (Recipient, Subject, Body)
            SELECT DISTINCT
                e.EmailAddress,
                CASE e.EmailType
                    WHEN 'OpenNotification' THEN CONCAT('RFQ Open: ', e.OOsRFQCode)
                    WHEN 'CloseNotification' THEN CONCAT('RFQ Closed: ', e.OOsRFQCode)
                    WHEN 'CancelNotification' THEN CONCAT('RFQ Cancelled: ', e.OOsRFQCode)
                    WHEN 'AwardNotification' THEN CONCAT('RFQ Awarded: ', e.OOsRFQCode)
                    WHEN 'NotAwardedNotification' THEN CONCAT('RFQ Not Awarded: ', e.OOsRFQCode)
                END AS Subject,
                CAST(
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
                      
                       -- ELSE NULL
                    END AS NVARCHAR(MAX)
                ) AS Body
            FROM #RFQEmailData e
            JOIN LinkSupplierRFQ lsr ON e.RFQID = lsr.RFQID AND e.SupplierNumber = lsr.SupplierNumber
            WHERE @CurrentDate IN (
                lsr.DateEmailSentOnAwarded,
                lsr.DateEmailSentOnCancel,
                lsr.DateEmailSentOnOpen,
                lsr.DateEmailSentOnClose,
                lsr.DateEmailSentOnNotAwarded
            )
            AND e.EmailType IN ('OpenNotification', 'NotAwardedNotification') 
            AND e.EmailAddress IS NOT NULL;

            -- Insert Invitation Records for RFQs that are now open
            INSERT INTO LinkRFQInvitationRecipient (RFQID, MasterContactID, EditDate, SupplierNumber)
            SELECT 
                e.RFQID,
                c.MasterContactID,
                @CurrentDate,
                e.SupplierNumber
            FROM #RFQEmailData e
            INNER JOIN MasterContact c ON c.EmailAddress = e.EmailAddress
            WHERE e.StartDate < @CurrentDate
                AND e.DateEmailSentOnOpen IS NULL
                AND e.MDRFQStatusID = @StatusAuthorised;

            -- Log RFQ changes
            IF EXISTS (SELECT 1 FROM #RFQLog)
            BEGIN
				insert into RFQLog
				select * from #RFQLog;
            END;

            -- Log LinkSupplierRFQ changes
			 IF EXISTS (SELECT 1 FROM #LinkRFQSupplierLog)
            BEGIN
				insert into LinkSupplierRFQLog
				select * from #LinkRFQSupplierLog;
            END;

            -- Commit transaction for this batch
			PRINT 'Before COMMIT: @@TRANCOUNT = ' + CAST(@@TRANCOUNT AS VARCHAR);
            COMMIT TRANSACTION;
            PRINT 'After COMMIT: @@TRANCOUNT = ' + CAST(@@TRANCOUNT AS VARCHAR);


            -- Update progress counters
            SET @ProcessedCount = @ProcessedCount + @CurrentBatchSize;
            SET @BatchID = @BatchID + 1;
            
            -- Clean up batch temporary tables
            DROP TABLE #RFQBatch;
            DROP TABLE #RFQEmailData;
            DROP TABLE #RFQLog;
            DROP TABLE #LinkRFQSupplierLog;
            DROP TABLE #RFQCounts;
            
            -- Add a progress log
            PRINT 'Completed batch ' + CAST(@BatchID - 1 AS VARCHAR) + 
                  '. Processed ' + CAST(@ProcessedCount AS VARCHAR) + 
                  ' of ' + CAST(@TotalRFQs AS VARCHAR) + ' RFQs';



				  			SELECT COUNT(*) AS UpdatedRFQs 
							FROM RFQ 
							WHERE MDRFQStatusID = 1
							  AND EditDate >= DATEADD(MINUTE, -1, @CurrentDate);

        END;

        -- Final cleanup
        DROP TABLE #StatusConfig;
        
        PRINT 'Procedure completed successfully. Total RFQs processed: ' + CAST(@ProcessedCount AS VARCHAR);
        
    END TRY
    BEGIN CATCH
        -- If transaction is still active, roll it back
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
            
        -- Clean up any temporary tables that might still exist
        IF OBJECT_ID('tempdb..#StatusConfig') IS NOT NULL DROP TABLE #StatusConfig;
        IF OBJECT_ID('tempdb..#RFQBatch') IS NOT NULL DROP TABLE #RFQBatch;
        IF OBJECT_ID('tempdb..#RFQEmailData') IS NOT NULL DROP TABLE #RFQEmailData;
        IF OBJECT_ID('tempdb..#RFQLog') IS NOT NULL DROP TABLE #RFQLog;
        IF OBJECT_ID('tempdb..#LinkRFQSupplierLog') IS NOT NULL DROP TABLE #LinkRFQSupplierLog;
        IF OBJECT_ID('tempdb..#RFQCounts') IS NOT NULL DROP TABLE #RFQCounts;

        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        
        -- Log error details
        PRINT 'Error occurred during batch processing: ' + @ErrorMessage;
        PRINT 'Batch ID: ' + CAST(@BatchID AS VARCHAR) + ', Processed Count: ' + CAST(@ProcessedCount AS VARCHAR);
        
        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END
GO
