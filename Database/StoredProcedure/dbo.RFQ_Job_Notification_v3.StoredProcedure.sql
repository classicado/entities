USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RFQ_Job_Notification_v3]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
--  (Refactored for high volume)
-- Create date: 18-07-2019 (Refactored 2025/04/10)
-- =================================================================================================== 
create     PROCEDURE [dbo].[RFQ_Job_Notification_v3]
	@email_profile_name varchar(100) = 'CSD Development Mail',
	@From_email_address varchar(100) = 'CSD Info <csd.info@csd.gov.za>'
AS 
BEGIN
	SET NOCOUNT ON;
	
	BEGIN TRY
		BEGIN TRANSACTION;
		
		-- Declare status variables once
		DECLARE @OpenStatus int = (SELECT TOP 1 [MDRFQStatusID] FROM [MDRFQStatus] WHERE [Name] = 'Open');
		DECLARE @CreatedStatus int = (SELECT TOP 1 [MDRFQStatusID] FROM [MDRFQStatus] WHERE [Name] = 'Created');
		DECLARE @AuthorisedStatus int = (SELECT TOP 1 [MDRFQStatusID] FROM [MDRFQStatus] WHERE [EventCode] = 'Status_Authorised');
		DECLARE @CancelledStatus int = (SELECT TOP 1 [MDRFQStatusID] FROM [MDRFQStatus] WHERE [Name] = 'Cancelled');
		DECLARE @ClosedStatus int = (SELECT TOP 1 [MDRFQStatusID] FROM [MDRFQStatus] WHERE [Name] = 'Closed');
		DECLARE @AwardedStatus int = (SELECT TOP 1 [MDRFQStatusID] FROM [MDRFQStatus] WHERE [Name] = 'Awarded');
		DECLARE @NotWardedStatus int = (SELECT MDRFQStatusID FROM MDRFQStatus WHERE EventCode = 'Status_NotAwarded');
		
		-- Other common variables
		DECLARE @BatchUserID int = (SELECT TOP 1 c.UserID FROM ContactDetails c WHERE c.Email = 'csd.rfqbatch@treasury.gov.za');
		DECLARE @CommunicationTypeID int = (SELECT TOP 1 t.CommunicationTypeID FROM MDCommunicationType t WHERE t.Code = '01');
		DECLARE @CreatedDate DateTime = GETDATE();
		DECLARE @UserInboxIDOut uniqueidentifier = NULL;
		DECLARE @SendToInbox bit = 0;
		
		-- Email banner setup based on server environment
		DECLARE @DatabaseName NVARCHAR(128) = DB_NAME();
		DECLARE @ServerName NVARCHAR(128) = LOWER(@@SERVERNAME);
		DECLARE @ImageHtmlTag NVARCHAR(128) = '<img src="https://uat.csd.gov.za/Images/EmailBanner.jpg" width="900" />';
		
		IF @ServerName = LOWER('DEVCSDSQLV1\SQL2012')
		BEGIN
			SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerDev.jpg" width="900" />';
		END
		ELSE IF @ServerName = 'testcsdsqlv1\sql2012'
		BEGIN
			SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerTest.jpg" width="900" />';
		END
		ELSE IF @ServerName = LOWER('UATCsdSqlV2\SQL2012') OR @ServerName = LOWER('UATCsdSqlV1\SQL2012')
		BEGIN
			SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/EmailBanner.jpg" width="900" />';
		END
		
		PRINT 'Server: ' + @ServerName;


		
		-- ===================================================================
		-- PART 1: Process RFQ Status Updates in Batches (instead of row-by-row)
		-- ===================================================================
		
		-- 1.1. Authorised to Open status
		-- Get RFQs that need to be changed from Authorised to Open
		IF OBJECT_ID('tempdb..#AuthorisedToOpen') IS NOT NULL
			DROP TABLE #AuthorisedToOpen;
			
		SELECT RFQID
		INTO #AuthorisedToOpen
		FROM [RFQ]
		WHERE MDRFQStatusID = @AuthorisedStatus
		  AND GETDATE() >= StartDate;
		  
		-- Update RFQs from Authorised to Open
		UPDATE r
		SET 
			MDRFQStatusID = @OpenStatus,
			EditUserID = @BatchUserID,
			EditDate = GETDATE(),
			IsOpen = 1
		FROM [RFQ] r
		INNER JOIN #AuthorisedToOpen ato ON r.RFQID = ato.RFQID;
		
		-- Log updates to RFQLog for Authorised to Open
		INSERT INTO [dbo].[RFQLog] (
			RFQID, OOSPublisherID, OOsRFQCode, CSDRFQCode, Title,
			RFQDistributorUserID, GeneralInformation, StartDate, ClosingDate,
			CreatedUserID, CreatedDate, EditUserID, EditDate, Deleted,
			EnquiryEmail, MDRFQStatusID, MDRFQCancellationReasonID,
			InvitedSupplierCount, RFQFilesCount, ValidityDate,
			MDRFQAuthoriserStatusID, AuthorisedBy, AuthorisedDate
		)
		SELECT 
			r.RFQID, r.OOSPublisherID, r.OOsRFQCode, r.CSDRFQCode, r.Title,
			r.RFQDistributorUserID, r.GeneralInformation, r.StartDate, r.ClosingDate,
			r.CreatedUserID, r.CreatedDate, @BatchUserID, GETDATE(), r.Deleted,
			r.EnquiryEmail, @OpenStatus, NULL,
			(SELECT COUNT(*) FROM LinkSupplierRFQ lr WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)),
			(SELECT COUNT(*) FROM RFQFile f WHERE f.RFQID = r.RFQID AND f.Deleted = 0),
			r.ValidityDate, r.MDRFQAuthoriserStatusID, @BatchUserID, GETDATE()
		FROM [RFQ] r
		INNER JOIN #AuthorisedToOpen ato ON r.RFQID = ato.RFQID;




			IF OBJECT_ID('tempdb..#Cancelled') IS NOT NULL
			DROP TABLE #Cancelled;

		--declare @BatchUserID int=1913;
			--- get by cancelled status

		SELECT RFQID
		INTO #Cancelled
		FROM [RFQ]
		WHERE MDRFQStatusID = (SELECT TOP 1 [MDRFQStatusID] FROM [MDRFQStatus] WHERE [Name] = 'Cancelled') --@CancelledStatus
		  --AND MDRFQAuthoriserStatusID IS NULL
		  AND GETDATE()<=ValidityDate;
	select * from #Cancelled
		  --update RFQ
		UPDATE r
		SET 
			
			MDRFQAuthoriserStatusID =6,-- (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Cancellation_Not_Authorised'),
			--MDRFQStatusID=4, --closed
			AuthorisedBy = @BatchUserID,
			AuthorisedDate = GETDATE(),
			EditUserID = @BatchUserID,
			EditDate = GETDATE()
		FROM [RFQ] r
		INNER JOIN #Cancelled c ON r.RFQID = c.RFQID;

		--log rfq changes
			INSERT INTO [dbo].[RFQLog] (
			RFQID, OOSPublisherID, OOsRFQCode, CSDRFQCode, Title,
			RFQDistributorUserID, GeneralInformation, StartDate, ClosingDate,
			CreatedUserID, CreatedDate, EditUserID, EditDate, Deleted,
			EnquiryEmail, MDRFQStatusID, MDRFQCancellationReasonID,
			InvitedSupplierCount, RFQFilesCount, ValidityDate,
			MDRFQAuthoriserStatusID, AuthorisedBy, AuthorisedDate
		)
		SELECT 
			r.RFQID, r.OOSPublisherID, r.OOsRFQCode, r.CSDRFQCode, r.Title,
			r.RFQDistributorUserID, r.GeneralInformation, r.StartDate, r.ClosingDate,
			r.CreatedUserID, r.CreatedDate, @BatchUserID, GETDATE(), r.Deleted,
			r.EnquiryEmail, r.MDRFQStatusID, r.MDRFQCancellationReasonID,
			(SELECT COUNT(*) FROM LinkSupplierRFQ lr WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)),
			(SELECT COUNT(*) FROM RFQFile f WHERE f.RFQID = r.RFQID AND f.Deleted = 0),
			r.ValidityDate, (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Cancellation_Not_Authorised'), @BatchUserID, GETDATE()
		FROM [RFQ] r
		INNER JOIN #Cancelled nqq ON r.RFQID = nqq.RFQID;
		
		
		IF OBJECT_ID('tempdb..##CancelledNotAuth') IS NOT NULL
			DROP TABLE #CancelledNotAuth;

			--- get by cancellation not auth status

		SELECT RFQID
		INTO #CancelledNotAuth
		FROM [RFQ]
		WHERE  MDRFQAuthoriserStatusID =6
		  --AND MDRFQAuthoriserStatusID IS NULL
		select * from #CancelledNotAuth
		UPDATE r
		SET 
			MDRFQStatusID=4, --closed
			AuthorisedBy = @BatchUserID,
			AuthorisedDate = GETDATE(),
			EditUserID = @BatchUserID,
			EditDate = GETDATE()
		FROM [RFQ] r
		INNER JOIN #CancelledNotAuth c ON r.RFQID = c.RFQID;

		--log rfq changes
			INSERT INTO [dbo].[RFQLog] (
			RFQID, OOSPublisherID, OOsRFQCode, CSDRFQCode, Title,
			RFQDistributorUserID, GeneralInformation, StartDate, ClosingDate,
			CreatedUserID, CreatedDate, EditUserID, EditDate, Deleted,
			EnquiryEmail, MDRFQStatusID, MDRFQCancellationReasonID,
			InvitedSupplierCount, RFQFilesCount, ValidityDate,
			MDRFQAuthoriserStatusID, AuthorisedBy, AuthorisedDate
		)
		SELECT 
			r.RFQID, r.OOSPublisherID, r.OOsRFQCode, r.CSDRFQCode, r.Title,
			r.RFQDistributorUserID, r.GeneralInformation, r.StartDate, r.ClosingDate,
			r.CreatedUserID, r.CreatedDate, @BatchUserID, GETDATE(), r.Deleted,
			r.EnquiryEmail, 4, r.MDRFQCancellationReasonID,
			(SELECT COUNT(*) FROM LinkSupplierRFQ lr WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)),
			(SELECT COUNT(*) FROM RFQFile f WHERE f.RFQID = r.RFQID AND f.Deleted = 0),
			r.ValidityDate, r.MDRFQAuthoriserStatusID, @BatchUserID, GETDATE()
		FROM [RFQ] r
		INNER JOIN #CancelledNotAuth cna ON r.RFQID = cna.RFQID;


		--- now if no responses, update for cancelled RFQs
		
		IF OBJECT_ID('tempdb..#ClosedAndCancelledNotAuthRFQs') IS NOT NULL
			DROP TABLE #ClosedAndCancelledNotAuthRFQs;

		--- get closed and with Cancellation_Not_Authorised RFQs	
		SELECT DISTINCT r.RFQID
		INTO #ClosedAndCancelledNotAuthRFQs
		FROM [RFQ] r
		LEFT JOIN (
			SELECT RFQID
			FROM LinkSupplierRFQ 
			WHERE MDRFQItemDetailQuotationStatusID = 2
			GROUP BY RFQID
		) lsr ON r.RFQID = lsr.RFQID
		WHERE (r.MDRFQStatusID = 4)
		  AND (r.MDRFQAuthoriserStatusID= (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Cancellation_Not_Authorised'))
		  AND lsr.RFQID IS NULL;
		  
		
		-- Update RFQs with no quotations
		UPDATE r
		SET 
			MDRFQStatusID = 6,
			MDRFQAuthoriserStatusID = 5,
			MDRFQCancellationReasonID = 3,
			AuthorisedBy = @BatchUserID,
			AuthorisedDate = GETDATE(),
			EditDate = GETDATE(),
			EditUserID =  @BatchUserID
		FROM [RFQ] r
		INNER JOIN #ClosedAndCancelledNotAuthRFQs nq ON r.RFQID = nq.RFQID;
		
		-- Log updates to RFQLog for no quotation RFQs
		INSERT INTO [dbo].[RFQLog] (
			RFQID, OOSPublisherID, OOsRFQCode, CSDRFQCode, Title,
			RFQDistributorUserID, GeneralInformation, StartDate, ClosingDate,
			CreatedUserID, CreatedDate, EditUserID, EditDate, Deleted,
			EnquiryEmail, MDRFQStatusID, MDRFQCancellationReasonID,
			InvitedSupplierCount, RFQFilesCount, ValidityDate,
			MDRFQAuthoriserStatusID, AuthorisedBy, AuthorisedDate
		)
		SELECT 
			r.RFQID, r.OOSPublisherID, r.OOsRFQCode, r.CSDRFQCode, r.Title,
			r.RFQDistributorUserID, r.GeneralInformation, r.StartDate, r.ClosingDate,
			r.CreatedUserID, r.CreatedDate, @BatchUserID, GETDATE(), r.Deleted,
			r.EnquiryEmail, 6, 3,
			(SELECT COUNT(*) FROM LinkSupplierRFQ lr WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)),
			(SELECT COUNT(*) FROM RFQFile f WHERE f.RFQID = r.RFQID AND f.Deleted = 0),
			r.ValidityDate, 5, @BatchUserID, GETDATE()
		FROM [RFQ] r
		INNER JOIN #ClosedAndCancelledNotAuthRFQs nq ON r.RFQID = nq.RFQID;






		
		-- 1.2. Open to Closed status
		-- Get RFQs that need to be changed from Open to Closed
		IF OBJECT_ID('tempdb..#OpenToClosed') IS NOT NULL
			DROP TABLE #OpenToClosed;
			
		SELECT RFQID
		INTO #OpenToClosed
		FROM [RFQ]
		WHERE MDRFQStatusID = @OpenStatus
		  AND GETDATE() >= ClosingDate;
		  
		-- Update RFQs from Open to Closed
		UPDATE r
		SET 
			MDRFQStatusID = @ClosedStatus,
			EditUserID = @BatchUserID,
			EditDate = GETDATE()
		FROM [RFQ] r
		INNER JOIN #OpenToClosed otc ON r.RFQID = otc.RFQID;
		
		-- Update supplier quotation status for closed RFQs
		UPDATE lsid
		SET MDRFQItemDetailQuotationStatusID = 4
		FROM LinkRFQSupplierItemDetail lsid
		INNER JOIN #OpenToClosed otc ON lsid.RFQID = otc.RFQID
		WHERE lsid.MDRFQItemDetailQuotationStatusID = 1;
		
		UPDATE lsr
		SET MDRFQItemDetailQuotationStatusID = 4
		FROM LinkSupplierRFQ lsr
		INNER JOIN #OpenToClosed otc ON lsr.RFQID = otc.RFQID
		WHERE lsr.MDRFQItemDetailQuotationStatusID = 1;
		
		-- Log updates to RFQLog for Open to Closed
		INSERT INTO [dbo].[RFQLog] (
			RFQID, OOSPublisherID, OOsRFQCode, CSDRFQCode, Title,
			RFQDistributorUserID, GeneralInformation, StartDate, ClosingDate,
			CreatedUserID, CreatedDate, EditUserID, EditDate, Deleted,
			EnquiryEmail, MDRFQStatusID, MDRFQCancellationReasonID,
			InvitedSupplierCount, RFQFilesCount, ValidityDate,
			MDRFQAuthoriserStatusID, AuthorisedBy, AuthorisedDate
		)
		SELECT 
			r.RFQID, r.OOSPublisherID, r.OOsRFQCode, r.CSDRFQCode, r.Title,
			r.RFQDistributorUserID, r.GeneralInformation, r.StartDate, r.ClosingDate,
			r.CreatedUserID, r.CreatedDate, @BatchUserID, GETDATE(), r.Deleted,
			r.EnquiryEmail, @ClosedStatus, NULL,
			(SELECT COUNT(*) FROM LinkSupplierRFQ lr WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)),
			(SELECT COUNT(*) FROM RFQFile f WHERE f.RFQID = r.RFQID AND f.Deleted = 0),
			r.ValidityDate, r.MDRFQAuthoriserStatusID, @BatchUserID, GETDATE()
		FROM [RFQ] r
		INNER JOIN #OpenToClosed otc ON r.RFQID = otc.RFQID;
		
		-- 1.3. Handle RFQs with no responses
		-- Get RFQs that have no quotations
		IF OBJECT_ID('tempdb..#NoQuotationRFQs') IS NOT NULL
			DROP TABLE #NoQuotationRFQs;
			
		SELECT DISTINCT r.RFQID
		INTO #NoQuotationRFQs
		FROM [RFQ] r
		LEFT JOIN (
			SELECT RFQID
			FROM LinkSupplierRFQ 
			WHERE MDRFQItemDetailQuotationStatusID = 2
			GROUP BY RFQID
		) lsr ON r.RFQID = lsr.RFQID
		WHERE (r.MDRFQStatusID = 1 OR r.MDRFQStatusID = 4)
		  AND (r.MDRFQAuthoriserStatusID IS NULL or r.MDRFQAuthoriserStatusID= (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Cancellation_Not_Authorised'))
		  AND GETDATE() >= r.ClosingDate
		  AND lsr.RFQID IS NULL;
		  
		 --- select * from #NoQuotationRFQs
		-- Update RFQs with no quotations
		UPDATE r
		SET 
			MDRFQStatusID = 6,
			MDRFQAuthoriserStatusID = 5,
			MDRFQCancellationReasonID = 3,
			AuthorisedBy = @BatchUserID,
			AuthorisedDate = GETDATE(),
			EditDate = GETDATE(),
			EditUserID =  @BatchUserID
		FROM [RFQ] r
		INNER JOIN #NoQuotationRFQs nq ON r.RFQID = nq.RFQID;
		
		-- Log updates to RFQLog for no quotation RFQs
		INSERT INTO [dbo].[RFQLog] (
			RFQID, OOSPublisherID, OOsRFQCode, CSDRFQCode, Title,
			RFQDistributorUserID, GeneralInformation, StartDate, ClosingDate,
			CreatedUserID, CreatedDate, EditUserID, EditDate, Deleted,
			EnquiryEmail, MDRFQStatusID, MDRFQCancellationReasonID,
			InvitedSupplierCount, RFQFilesCount, ValidityDate,
			MDRFQAuthoriserStatusID, AuthorisedBy, AuthorisedDate
		)
		SELECT 
			r.RFQID, r.OOSPublisherID, r.OOsRFQCode, r.CSDRFQCode, r.Title,
			r.RFQDistributorUserID, r.GeneralInformation, r.StartDate, r.ClosingDate,
			r.CreatedUserID, r.CreatedDate, @BatchUserID, GETDATE(), r.Deleted,
			r.EnquiryEmail, 6, 3,
			(SELECT COUNT(*) FROM LinkSupplierRFQ lr WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)),
			(SELECT COUNT(*) FROM RFQFile f WHERE f.RFQID = r.RFQID AND f.Deleted = 0),
			r.ValidityDate, 5, @BatchUserID, GETDATE()
		FROM [RFQ] r
		INNER JOIN #NoQuotationRFQs nq ON r.RFQID = nq.RFQID;
		
		-- 1.4. Handle Awarded RFQs after validity date
		-- Get Awarded RFQs past validity date
		IF OBJECT_ID('tempdb..#AwardedExpired') IS NOT NULL
			DROP TABLE #AwardedExpired;
			
		SELECT RFQID
		INTO #AwardedExpired
		FROM [RFQ]
		WHERE MDRFQStatusID = @AwardedStatus
		  AND MDRFQAuthoriserStatusID IS NULL
		  AND GETDATE() >= ValidityDate;
		  
		-- Update Awarded RFQs past validity date
		UPDATE r
		SET 
			MDRFQAuthoriserStatusID = (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Award_Not_Authorised'),
			AuthorisedBy = @BatchUserID,
			AuthorisedDate = GETDATE(),
			MDRFQStatusID = 6,
			MDRFQCancellationReasonID = 5,
			EditUserID = @BatchUserID,
			EditDate = GETDATE()
		FROM [RFQ] r
		INNER JOIN #AwardedExpired ae ON r.RFQID = ae.RFQID;


			-- Log updates to RFQLog for Awarded RFQs past validity date
		INSERT INTO [dbo].[RFQLog] (
			RFQID, OOSPublisherID, OOsRFQCode, CSDRFQCode, Title,
			RFQDistributorUserID, GeneralInformation, StartDate, ClosingDate,
			CreatedUserID, CreatedDate, EditUserID, EditDate, Deleted,
			EnquiryEmail, MDRFQStatusID, MDRFQCancellationReasonID,
			InvitedSupplierCount, RFQFilesCount, ValidityDate,
			MDRFQAuthoriserStatusID, AuthorisedBy, AuthorisedDate
		)
		SELECT 
			r.RFQID, r.OOSPublisherID, r.OOsRFQCode, r.CSDRFQCode, r.Title,
			r.RFQDistributorUserID, r.GeneralInformation, r.StartDate, r.ClosingDate,
			r.CreatedUserID, r.CreatedDate, @BatchUserID, GETDATE(), r.Deleted,
			r.EnquiryEmail, 6, 5,
			(SELECT COUNT(*) FROM LinkSupplierRFQ lr WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)),
			(SELECT COUNT(*) FROM RFQFile f WHERE f.RFQID = r.RFQID AND f.Deleted = 0),
			r.ValidityDate, (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Award_Not_Authorised'), @BatchUserID, GETDATE()
		FROM [RFQ] r
		INNER JOIN #AwardedExpired nq ON r.RFQID = nq.RFQID;

	
		-- 1.5. Handle Not Awarded RFQs after validity date
		-- Get Not Awarded RFQs past validity date
		IF OBJECT_ID('tempdb..#NotAwardedExpired') IS NOT NULL
			DROP TABLE #NotAwardedExpired;
			
		SELECT RFQID
		INTO #NotAwardedExpired
		FROM [RFQ]
		WHERE MDRFQStatusID = @NotWardedStatus
		  AND MDRFQAuthoriserStatusID IS NULL
		  AND GETDATE() >= ValidityDate;
		  
		-- Update Not Awarded RFQs past validity date
		UPDATE r
		SET 
			MDRFQAuthoriserStatusID = (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Not_Awarded_Not_Authorised'),
			AuthorisedBy = @BatchUserID,
			AuthorisedDate = GETDATE(),
			MDRFQCancellationReasonID = 5,
			EditUserID = @BatchUserID,
			EditDate = GETDATE()
		FROM [RFQ] r
		INNER JOIN #NotAwardedExpired nae ON r.RFQID = nae.RFQID;


		-- Log updates to RFQLog for Not Awarded RFQs past validity date
		INSERT INTO [dbo].[RFQLog] (
			RFQID, OOSPublisherID, OOsRFQCode, CSDRFQCode, Title,
			RFQDistributorUserID, GeneralInformation, StartDate, ClosingDate,
			CreatedUserID, CreatedDate, EditUserID, EditDate, Deleted,
			EnquiryEmail, MDRFQStatusID, MDRFQCancellationReasonID,
			InvitedSupplierCount, RFQFilesCount, ValidityDate,
			MDRFQAuthoriserStatusID, AuthorisedBy, AuthorisedDate
		)
		SELECT 
			r.RFQID, r.OOSPublisherID, r.OOsRFQCode, r.CSDRFQCode, r.Title,
			r.RFQDistributorUserID, r.GeneralInformation, r.StartDate, r.ClosingDate,
			r.CreatedUserID, r.CreatedDate, @BatchUserID, GETDATE(), r.Deleted,
			r.EnquiryEmail, r.MDRFQStatusID, 5,
			(SELECT COUNT(*) FROM LinkSupplierRFQ lr WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)),
			(SELECT COUNT(*) FROM RFQFile f WHERE f.RFQID = r.RFQID AND f.Deleted = 0),
			r.ValidityDate, (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Not_Awarded_Not_Authorised'), @BatchUserID, GETDATE()
		FROM [RFQ] r
		INNER JOIN #NotAwardedExpired nq ON r.RFQID = nq.RFQID;


		-- 1.6. Handle Cancelled RFQs after validity date
		-- Get Cancelled RFQs past validity date
		IF OBJECT_ID('tempdb..#CancelledExpired') IS NOT NULL
			DROP TABLE #CancelledExpired;
			
		SELECT RFQID
		INTO #CancelledExpired
		FROM [RFQ]
		WHERE MDRFQStatusID = @CancelledStatus
		  AND MDRFQAuthoriserStatusID IS NULL
		  AND GETDATE() >= ValidityDate;
		  
		-- Update Cancelled RFQs past validity date
		UPDATE r
		SET 
			MDRFQAuthoriserStatusID = (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Cancellation_Not_Authorised'),
			AuthorisedBy = @BatchUserID,
			AuthorisedDate = GETDATE(),
			EditUserID = @BatchUserID,
			EditDate = GETDATE()
		FROM [RFQ] r
		INNER JOIN #CancelledExpired ce ON r.RFQID = ce.RFQID;

		-- Log updates to RFQLog for Cancelled RFQs past validity date
			INSERT INTO [dbo].[RFQLog] (
			RFQID, OOSPublisherID, OOsRFQCode, CSDRFQCode, Title,
			RFQDistributorUserID, GeneralInformation, StartDate, ClosingDate,
			CreatedUserID, CreatedDate, EditUserID, EditDate, Deleted,
			EnquiryEmail, MDRFQStatusID, MDRFQCancellationReasonID,
			InvitedSupplierCount, RFQFilesCount, ValidityDate,
			MDRFQAuthoriserStatusID, AuthorisedBy, AuthorisedDate
		)
		SELECT 
			r.RFQID, r.OOSPublisherID, r.OOsRFQCode, r.CSDRFQCode, r.Title,
			r.RFQDistributorUserID, r.GeneralInformation, r.StartDate, r.ClosingDate,
			r.CreatedUserID, r.CreatedDate, @BatchUserID, GETDATE(), r.Deleted,
			r.EnquiryEmail, r.MDRFQStatusID, r.MDRFQCancellationReasonID,
			(SELECT COUNT(*) FROM LinkSupplierRFQ lr WHERE lr.RFQID = r.RFQID AND (lr.UnInvited = 0 OR lr.UnInvited IS NULL)),
			(SELECT COUNT(*) FROM RFQFile f WHERE f.RFQID = r.RFQID AND f.Deleted = 0),
			r.ValidityDate, (SELECT TOP 1 MDRFQAuthoriserStatusID FROM MDRFQAuthoriserStatus WHERE EventCode = 'Cancellation_Not_Authorised'), @BatchUserID, GETDATE()
		FROM [RFQ] r
		INNER JOIN #CancelledExpired nq ON r.RFQID = nq.RFQID;

		--17
		


		-- ===================================================================
		-- PART 2: Process notifications for suppliers
		-- ===================================================================
		
		-- 2.1. Process Open RFQ Invitations (Authorised to Open)
		-- Create temporary table to store invitation notifications
		IF OBJECT_ID('tempdb..#InvitationNotifications') IS NOT NULL
			DROP TABLE #InvitationNotifications;
			
		SELECT 
			r.RFQID,
			r.OOSPublisherID,
			r.OOsRFQCode,
			r.CSDRFQCode,
			r.Title,
			r.GeneralInformation,
			r.StartDate,
			r.ClosingDate,
			r.ValidityDate,
			r.IsThereBriefingSession,
			CASE WHEN r.IsThereBriefingSession = 1 THEN 'Yes' ELSE 'No' END AS IsThereBriefingSessionStr,
			gt.[Name] AS OOSName,
			lsr.LinkSupplierRFQID,
			lsr.SupplierNumber,
			lsr.LegalName,
			mc.MasterContactID,
			mc.EmailAddress,
			mc.[Name] AS FirstName,
			mc.Surname AS LastName,
			(SELECT TOP 1 UserID FROM ContactDetails WHERE Email = mc.EmailAddress) AS UserID
		INTO #InvitationNotifications
		FROM [RFQ] r
		INNER JOIN #AuthorisedToOpen ato ON r.RFQID = ato.RFQID
		INNER JOIN [MDGovernmentType] gt ON r.OOSPublisherID = gt.GovernmentTypeID
		INNER JOIN LinkSupplierRFQ lsr ON r.RFQID = lsr.RFQID
		INNER JOIN LinkMasterSupplierContact lmsc ON lmsc.MasterSupplierID = (
			SELECT TOP 1 MasterSupplierIdentificationID 
			FROM MasterSupplierIdentification 
			WHERE SupplierNumber = lsr.SupplierNumber
		)
		INNER JOIN LinkMasterContactType lmct ON lmct.MasterContactID = lmsc.MasterContactID
		INNER JOIN MasterContact mc ON mc.MasterContactID = lmsc.MasterContactID
		INNER JOIN MDContactType ct ON ct.ContactTypeID = lmct.ContactTypeID
		WHERE (lsr.UnInvited = 0 OR lsr.UnInvited IS NULL)
		  AND lsr.DateEmailSentOnOpen IS NULL
		  AND ct.EventCode = 'TYPE_BID_OFFICE';
		
		-- Update DateEmailSentOnOpen for suppliers
		UPDATE lsr
		SET DateEmailSentOnOpen = GETDATE()
		FROM LinkSupplierRFQ lsr
		INNER JOIN #InvitationNotifications inv ON lsr.LinkSupplierRFQID = inv.LinkSupplierRFQID;
		
		-- 2.2. Process Cancellation Notifications
		-- Create temporary table to store cancellation notifications
		IF OBJECT_ID('tempdb..#CancellationNotifications') IS NOT NULL
			DROP TABLE #CancellationNotifications;
			
		SELECT 
			r.RFQID,
			r.OOSPublisherID,
			r.OOsRFQCode,
			r.CSDRFQCode,
			r.Title,
			r.EditDate,
			gt.[Name] AS OOSName,
			lsr.LinkSupplierRFQID,
			lsr.SupplierNumber,
			lsr.LegalName,
			mc.MasterContactID,
			mc.EmailAddress,
			mc.[Name] AS FirstName,
			mc.Surname AS LastName,
			(SELECT TOP 1 UserID FROM ContactDetails WHERE Email = mc.EmailAddress) AS UserID
		INTO #CancellationNotifications
		FROM [RFQ] r
		INNER JOIN [MDGovernmentType] gt ON r.OOSPublisherID = gt.GovernmentTypeID
		INNER JOIN LinkSupplierRFQ lsr ON r.RFQID = lsr.RFQID
		INNER JOIN LinkMasterSupplierContact lmsc ON lmsc.MasterSupplierID = (
			SELECT TOP 1 MasterSupplierIdentificationID 
			FROM MasterSupplierIdentification 
			WHERE SupplierNumber = lsr.SupplierNumber
		)
		INNER JOIN LinkMasterContactType lmct ON lmct.MasterContactID = lmsc.MasterContactID
		INNER JOIN MasterContact mc ON mc.MasterContactID = lmsc.MasterContactID
		INNER JOIN MDContactType ct ON ct.ContactTypeID = lmct.ContactTypeID
		WHERE r.MDRFQStatusID = @CancelledStatus
		  AND (lsr.UnInvited = 0 OR lsr.UnInvited IS NULL)
		  AND lsr.DateEmailSentOnCancel IS NULL
		  AND lsr.DateEmailSentOnOpen IS NOT NULL
		  AND ct.EventCode = 'TYPE_BID_OFFICE';
		
		-- Update DateEmailSentOnCancel for suppliers
		UPDATE lsr
		SET DateEmailSentOnCancel = GETDATE()
		FROM LinkSupplierRFQ lsr
		INNER JOIN #CancellationNotifications cn ON lsr.LinkSupplierRFQID = cn.LinkSupplierRFQID;
		
		-- 2.3. Process No Quotation Notifications
		-- Create temporary table to store no quotation notifications
		IF OBJECT_ID('tempdb..#NoQuotationNotifications') IS NOT NULL
			DROP TABLE #NoQuotationNotifications;
			
		SELECT 
			r.RFQID,
			r.OOSPublisherID,
			r.OOsRFQCode,
			r.CSDRFQCode,
			r.Title,
			gt.[Name] AS OOSName,
			lsr.LinkSupplierRFQID,
			lsr.SupplierNumber,
			lsr.LegalName,
			mc.MasterContactID,
			mc.EmailAddress,
			mc.[Name] AS FirstName,
			mc.Surname AS LastName,
			(SELECT TOP 1 UserID FROM ContactDetails WHERE Email = mc.EmailAddress) AS UserID
		INTO #NoQuotationNotifications
		FROM [RFQ] r
		INNER JOIN #NoQuotationRFQs nqr ON r.RFQID = nqr.RFQID
		INNER JOIN [MDGovernmentType] gt ON r.OOSPublisherID = gt.GovernmentTypeID
		INNER JOIN LinkSupplierRFQ lsr ON r.RFQID = lsr.RFQID
		INNER JOIN LinkMasterSupplierContact lmsc ON lmsc.MasterSupplierID = (
			SELECT TOP 1 MasterSupplierIdentificationID 
			FROM MasterSupplierIdentification 
			WHERE SupplierNumber = lsr.SupplierNumber
		)
		INNER JOIN LinkMasterContactType lmct ON lmct.MasterContactID = lmsc.MasterContactID
		INNER JOIN MasterContact mc ON mc.MasterContactID = lmsc.MasterContactID
		INNER JOIN MDContactType ct ON ct.ContactTypeID = lmct.ContactTypeID
		WHERE (lsr.UnInvited = 0 OR lsr.UnInvited IS NULL)
		  AND lsr.DateEmailSentOnAwarded IS NULL
		  AND ct.EventCode = 'TYPE_BID_OFFICE';
		
		-- Update DateEmailSentOnAwarded for suppliers with no quotations
		UPDATE lsr
		SET DateEmailSentOnAwarded = GETDATE()
		FROM LinkSupplierRFQ lsr
		INNER JOIN #NoQuotationNotifications nqn ON lsr.LinkSupplierRFQID = nqn.LinkSupplierRFQID;
		
		-- 2.4. Process Awarded Notifications
		-- Create temporary table to store awarded notifications
		IF OBJECT_ID('tempdb..#AwardedNotifications') IS NOT NULL
			DROP TABLE #AwardedNotifications;
			
		SELECT 
			r.RFQID,
			r.OOSPublisherID,
			r.OOsRFQCode,
			r.CSDRFQCode,
			r.Title,
			gt.[Name] AS OOSName,
			lsr.LinkSupplierRFQID,
			lsr.SupplierNumber,
			lsr.LegalName,
			mc.MasterContactID,
			mc.EmailAddress,
			mc.[Name] AS FirstName,
			mc.Surname AS LastName,
			(SELECT TOP 1 UserID FROM ContactDetails WHERE Email = mc.EmailAddress) AS UserID
		INTO #AwardedNotifications
		FROM [RFQ] r
		INNER JOIN #AwardedExpired ae ON r.RFQID = ae.RFQID
		INNER JOIN [MDGovernmentType] gt ON r.OOSPublisherID = gt.GovernmentTypeID
		INNER JOIN LinkSupplierRFQ lsr ON r.RFQID = lsr.RFQID
		INNER JOIN LinkMasterSupplierContact lmsc ON lmsc.MasterSupplierID = (
			SELECT TOP 1 MasterSupplierIdentificationID 
			FROM MasterSupplierIdentification 
			WHERE SupplierNumber = lsr.SupplierNumber
		)
		INNER JOIN LinkMasterContactType lmct ON lmct.MasterContactID = lmsc.MasterContactID
		INNER JOIN MasterContact mc ON mc.MasterContactID = lmsc.MasterContactID
		INNER JOIN MDContactType ct ON ct.ContactTypeID = lmct.ContactTypeID
		WHERE lsr.Awarded = 1
		  AND lsr.DateEmailSentOnAwarded IS NULL
		  AND lsr.DateEmailSentOnNotAwarded IS NULL
		  AND ct.EventCode = 'TYPE_BID_OFFICE';
		
		-- Update DateEmailSentOnAwarded for awarded suppliers
		UPDATE lsr
		SET DateEmailSentOnAwarded = GETDATE()
		FROM LinkSupplierRFQ lsr
		INNER JOIN #AwardedNotifications an ON lsr.LinkSupplierRFQID = an.LinkSupplierRFQID;
		
		-- 2.5. Process Not Awarded Notifications
		-- Create temporary table to store not awarded notifications
		IF OBJECT_ID('tempdb..#NotAwardedNotifications') IS NOT NULL
			DROP TABLE #NotAwardedNotifications;
			
		SELECT 
			r.RFQID,
			r.OOSPublisherID,
			r.OOsRFQCode,
			r.CSDRFQCode,
			r.Title,
			gt.[Name] AS OOSName,
			lsr.LinkSupplierRFQID,
			lsr.SupplierNumber,
			lsr.LegalName,
			mc.MasterContactID,
			mc.EmailAddress,
			mc.[Name] AS FirstName,
			mc.Surname AS LastName,
			(SELECT TOP 1 UserID FROM ContactDetails WHERE Email = mc.EmailAddress) AS UserID
		INTO #NotAwardedNotifications
		FROM [RFQ] r
		INNER JOIN #AwardedExpired ae ON r.RFQID = ae.RFQID
		INNER JOIN [MDGovernmentType] gt ON r.OOSPublisherID = gt.GovernmentTypeID
		INNER JOIN LinkSupplierRFQ lsr ON r.RFQID = lsr.RFQID
		INNER JOIN LinkMasterSupplierContact lmsc ON lmsc.MasterSupplierID = (
			SELECT TOP 1 MasterSupplierIdentificationID 
			FROM MasterSupplierIdentification 
			WHERE SupplierNumber = lsr.SupplierNumber
		)
		INNER JOIN LinkMasterContactType lmct ON lmct.MasterContactID = lmsc.MasterContactID
		INNER JOIN MasterContact mc ON mc.MasterContactID = lmsc.MasterContactID
		INNER JOIN MDContactType ct ON ct.ContactTypeID = lmct.ContactTypeID
		WHERE (lsr.Awarded = 0 OR lsr.Awarded IS NULL)
		  AND lsr.DateEmailSentOnNotAwarded IS NULL
		  AND lsr.DateEmailSentOnAwarded IS NULL
		  AND ct.EventCode = 'TYPE_BID_OFFICE';
		
		-- Update DateEmailSentOnNotAwarded for not awarded suppliers
		UPDATE lsr
		SET DateEmailSentOnNotAwarded = GETDATE()
		FROM LinkSupplierRFQ lsr
		INNER JOIN #NotAwardedNotifications nan ON lsr.LinkSupplierRFQID = nan.LinkSupplierRFQID;
		
		-- ===================================================================
		-- PART 3: Send notification emails
		-- ===================================================================
		
		-- 3.1. Send Invitation Emails
		DECLARE @InvitationID INT;
		DECLARE @InvitationCursor CURSOR;
		DECLARE @InvitationRFQID INT;
		DECLARE @InvitationSupplierNumber VARCHAR(100);
		DECLARE @InvitationLegalName NVARCHAR(1000);
		DECLARE @InvitationEmailAddress NVARCHAR(500);
		DECLARE @InvitationFirstName NVARCHAR(200);
		DECLARE @InvitationLastName NVARCHAR(200);
		DECLARE @InvitationUserID INT;
		DECLARE @InvitationMasterContactID INT;
		DECLARE @InvitationTitle NVARCHAR(MAX);
		DECLARE @InvitationGeneralInfo NVARCHAR(MAX);
		DECLARE @InvitationOOsRFQCode NVARCHAR(500);
		DECLARE @InvitationOOSName NVARCHAR(500);
		DECLARE @InvitationStartDate DATETIME;
		DECLARE @InvitationClosingDate DATETIME;
		DECLARE @InvitationValidityDate DATETIME;
		DECLARE @InvitationBriefingSessionStr NVARCHAR(10);
		DECLARE @InvitationBody NVARCHAR(MAX);
		DECLARE @InvitationSubject NVARCHAR(MAX);
		DECLARE @InvitationMessage NVARCHAR(MAX);
		
		SET @InvitationCursor = CURSOR FOR
			SELECT 
				RFQID, SupplierNumber, LegalName, EmailAddress, FirstName, LastName, 
				UserID, MasterContactID, Title, GeneralInformation, OOsRFQCode, 
				OOSName, StartDate, ClosingDate, ValidityDate, IsThereBriefingSessionStr
			FROM #InvitationNotifications;
			
		OPEN @InvitationCursor;
		FETCH NEXT FROM @InvitationCursor INTO 
			@InvitationRFQID, @InvitationSupplierNumber, @InvitationLegalName, 
			@InvitationEmailAddress, @InvitationFirstName, @InvitationLastName, 
			@InvitationUserID, @InvitationMasterContactID, @InvitationTitle, 
			@InvitationGeneralInfo, @InvitationOOsRFQCode, @InvitationOOSName, 
			@InvitationStartDate, @InvitationClosingDate, @InvitationValidityDate, 
			@InvitationBriefingSessionStr;
			
		WHILE @@FETCH_STATUS = 0
		BEGIN
			-- Create invitation message
			SET @InvitationMessage = '<p> You are invited to participate in this RFQ process as a potential supplier - '+ @InvitationLegalName + '.</p>' 
			+ '<p><strong> RFQ Number:</strong> '+ @InvitationOOsRFQCode + '<br/></p>'
			+ '<p><strong> RFQ Title:</strong> '+ @InvitationTitle + '<br/></p>'
			+ '<p><strong> RFQ Description:</strong><br/> '
			+ @InvitationGeneralInfo  + '</p>'
			+ '        <table style="border-width:1px; border-color:gray; border-style:solid;">
				<thead  style="background-color: #dddddd">
					<tr style="border-width:1px; border-color:grey; border-style:solid;">
						<th colspan="5" style="padding:2px;text-align:center;"><strong>RFQ Details</strong></th>
					</tr>
					<tr style="border-width:1px; border-style:solid;">
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">Organ of State</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">Publish Date</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">Closing Date</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">RFQ Validity Date</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">Briefing Session</th>
					</tr>
			<thead>
				<tbody>
					<tr style="border-width:1px; border-color:gray; border-style:solid;">
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + @InvitationOOSName + '</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT(@InvitationStartDate, 'dd-MM-yyyy HH:mm') + '</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT(@InvitationClosingDate, 'dd-MM-yyyy HH:mm') + '</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT(@InvitationValidityDate, 'dd-MM-yyyy') + '</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + @InvitationBriefingSessionStr + '</th>
					</tr>
				</tbody>
			</table>'
			+ '<p><strong>Please Note: </strong>The RFQ validity date begins after the closing date.</p> ';
			
			-- Create the full email body
			SET @InvitationBody = '<table width="900" style="font-family:Verdana; font-size:10pt;">
			<tr>
				<td>
					<div style="border-width:2px; border-color:gray; border-style:solid;">
						<div style="margin:15px">
							<br />
							' + @ImageHtmlTag + '
							<br /><br />
							<div>
								Dear '+ @InvitationFirstName +' ' + @InvitationLastName +'
								<br />
								<br />
								<p> You are invited to participate in this RFQ process as a potential supplier - '+ @InvitationLegalName + '.</p>' 
			+ '<p><strong> RFQ Number:</strong> '+ @InvitationOOsRFQCode + '<br/></p>'
			+ '<p><strong> RFQ Title:</strong> '+ @InvitationTitle + '<br/></p>'
			+ '<p><strong> RFQ Description:</strong><br/>' 
			+ @InvitationGeneralInfo  + '</p>'
			+ '<table style="border-width:1px; border-color:gray; border-style:solid;">
				<thead  style="background-color: #dddddd">
					<tr style="border-width:1px; border-color:grey; border-style:solid;">
						<th colspan="5" style="padding:2px;text-align:center;"><strong>RFQ Details</strong></th>
					</tr>
					<tr style="border-width:1px; border-style:solid;">
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">Organ of State</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">Publish Date</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">Closing Date</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">RFQ Validity Date</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">Briefing Session</th>
					</tr>
			<thead>
				<tbody>
					<tr style="border-width:1px; border-color:gray; border-style:solid;">
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + @InvitationOOSName + '</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT(@InvitationStartDate, 'dd-MM-yyyy HH:mm') + '</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT(@InvitationClosingDate, 'dd-MM-yyyy HH:mm') + '</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT(@InvitationValidityDate, 'dd-MM-yyyy') + '</th>
						<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + @InvitationBriefingSessionStr + '</th>
					</tr>
				</tbody>
			</table>'
			+ '<p><strong>Please Note: </strong>The RFQ validity date begins after the closing date.</p>'
								+'<p>To view more details about this RFQ, please login to your CSD account.</p>
							</div>
							<br />
							<img src="https://uat.csd.gov.za/Images/emailfooter.png" width="900" />
							<br />
							<br />
							<br />
							<div style="width:100%;background-color:#eeeded;padding:15px;">
								<center>
									<p>
										<div style="text-align:center;"><b>DISCLAIMER:</b> This email and its contents are subject to our email legal notice which can be viewed at http://www.treasury.gov.za/Email_Disclaimer.html</div>
									</p>
									<p>
										If you did not intend to register on the CSD and would like to <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> to CSD system generated emails, 
										click on <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> which will enable you to dis-associate yourself from a supplier or Organ of State or to delete a supplier master from the CSD.
									</p>
								</center>
							</div>
							<br />
						</div>
					</div>
				</td>
			</tr>
			</table>';
			
			-- Set the email subject
			SET @InvitationSubject = @InvitationSupplierNumber + ' RFQ Invitation - ' + @InvitationOOsRFQCode + ' ' + FORMAT(GETDATE(), 'dd-MM-yyyy HH:mm');
			
			-- Insert into RFQ invitation recipient log
			INSERT INTO LinkRFQInvitationRecipient (RFQID, MasterContactID, EditDate, SupplierNumber) 
			VALUES (@InvitationRFQID, @InvitationMasterContactID, GETDATE(), @InvitationSupplierNumber);
			
			-- Send the email
			EXEC msdb.dbo.sp_send_dbmail 
				@profile_name = 'DBMail',
				@recipients = @InvitationEmailAddress,
				@subject = @InvitationSubject,
				@body = @InvitationBody,
				@body_format = 'HTML';
			
			-- Add to user inbox if applicable
			IF @InvitationUserID IS NOT NULL
			BEGIN
				EXEC AddUpdateUserInbox 
					@UserInboxID = NULL,
					@UserID = @InvitationUserID,
					@CommunicationTypeID = @CommunicationTypeID,
					@Email = @InvitationEmailAddress,
					@CellphoneNumber = '',
					@Body = @InvitationBody,
					@IsRead = 0,
					@CreatedUserID = 0,
					@CreatedDate = @CreatedDate,
					@Subject = @InvitationSubject,
					@UserInboxIDOut = @UserInboxIDOut OUTPUT;
			END
			
			-- Get next invitation
			FETCH NEXT FROM @InvitationCursor INTO 
				@InvitationRFQID, @InvitationSupplierNumber, @InvitationLegalName, 
				@InvitationEmailAddress, @InvitationFirstName, @InvitationLastName, 
				@InvitationUserID, @InvitationMasterContactID, @InvitationTitle, 
				@InvitationGeneralInfo, @InvitationOOsRFQCode, @InvitationOOSName, 
				@InvitationStartDate, @InvitationClosingDate, @InvitationValidityDate, 
				@InvitationBriefingSessionStr;
		END
		
		CLOSE @InvitationCursor;
		DEALLOCATE @InvitationCursor;
		
-- 3.2. Send Cancellation Emails

    DECLARE @CancellationRFQID INT;
    DECLARE @CancellationSupplierNumber VARCHAR(100);
    DECLARE @CancellationLegalName NVARCHAR(1000);
    DECLARE @CancellationEmailAddress NVARCHAR(500);
    DECLARE @CancellationFirstName NVARCHAR(200);
    DECLARE @CancellationLastName NVARCHAR(200);
    DECLARE @CancellationUserID INT;
    DECLARE @CancellationMasterContactID INT;
    DECLARE @CancellationTitle NVARCHAR(MAX);
    DECLARE @CancellationOOsRFQCode NVARCHAR(500);
    DECLARE @CancellationOOSName NVARCHAR(500);
    DECLARE @CancellationEditDate DATETIME;
    DECLARE @CancellationBody NVARCHAR(MAX);
    DECLARE @CancellationSubject NVARCHAR(MAX);
    DECLARE @CancellationMessage NVARCHAR(MAX);
    
    -- Check if the temporary table exists before working with it
    IF OBJECT_ID('tempdb..#CancellationNotifications') IS NOT NULL
    BEGIN
        -- Check if there are any rows to process
        IF EXISTS (SELECT 1 FROM #CancellationNotifications)
        BEGIN
            -- Declare the cursor inside the block where it's used
            DECLARE CancellationCursor CURSOR LOCAL FOR
                SELECT 
                    RFQID, SupplierNumber, LegalName, EmailAddress, FirstName, LastName, 
                    UserID, MasterContactID, Title, OOsRFQCode, OOSName, EditDate
                FROM #CancellationNotifications;
                
            OPEN CancellationCursor;
            FETCH NEXT FROM CancellationCursor INTO 
                @CancellationRFQID, @CancellationSupplierNumber, @CancellationLegalName, 
                @CancellationEmailAddress, @CancellationFirstName, @CancellationLastName, 
                @CancellationUserID, @CancellationMasterContactID, @CancellationTitle, 
                @CancellationOOsRFQCode, @CancellationOOSName, @CancellationEditDate;
                
            WHILE @@FETCH_STATUS = 0
            BEGIN
                -- Create cancellation message
                SET @CancellationMessage = 'We regret to inform you that the following RFQ has been cancelled:'
                + '<p><strong> Organ of state:</strong> '+ @CancellationOOSName + '<br/>'
                + '<strong>Title:</strong> '+ @CancellationTitle +' <br/>'
                + '<strong>RFQ Number:</strong> '+ @CancellationOOsRFQCode  + '<br/>'
                + '<strong>Cancellation Date: '+ FORMAT(@CancellationEditDate, 'dd-MM-yyyy HH:mm')  + '</strong></p>';
                
                -- Create the full email body
                SET @CancellationBody = '<table width="900" style="font-family:Verdana; font-size:10pt;">
                <tr>
                    <td>
                        <div style="border-width:2px; border-color:gray; border-style:solid;">
                            <div style="margin:15px">
                                <br />
                                ' + @ImageHtmlTag + '
                                <br /><br />
                                <div>
                                    Dear '+ @CancellationFirstName +' ' + @CancellationLastName +'
                                    <br />
                                    <br />
                                    <p>' + @CancellationMessage + '</p>
                                    <p>Please log into your CSD account to view the RFQ details.</p>
                                </div>
                                <br />
                                <img src="https://uat.csd.gov.za/Images/emailfooter.png" width="900" />
                                <br />
                                <br />
                                <br />
                                <div style="width:100%;background-color:#eeeded;padding:15px;">
                                    <center>
                                        <p>
                                            <div style="text-align:center;"><b>DISCLAIMER:</b> This email and its contents are subject to our email legal notice which can be viewed at http://www.treasury.gov.za/Email_Disclaimer.html</div>
                                        </p>
                                        <p>
                                            If you did not intend to register on the CSD and would like to <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> to CSD system generated emails, 
                                            click on <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> which will enable you to dis-associate yourself from a supplier or Organ of State or to delete a supplier master from the CSD.
                                        </p>
                                    </center>
                                </div>
                                <br />
                            </div>
                        </div>
                    </td>
                </tr>
                </table>';
                
                -- Set the email subject
                SET @CancellationSubject = @CancellationSupplierNumber + ' RFQ Cancellation: ' + @CancellationOOsRFQCode + ' ' + FORMAT(GETDATE(), 'dd-MM-yyyy HH:mm');
                
                -- Send the email
                EXEC msdb.dbo.sp_send_dbmail 
                    @profile_name = 'DBMail',
                    @recipients = @CancellationEmailAddress,
                    @subject = @CancellationSubject,
                    @body = @CancellationBody,
                    @body_format = 'HTML';
                
                -- Add to user inbox if applicable
                IF @CancellationUserID IS NOT NULL
                BEGIN
                    EXEC AddUpdateUserInbox 
                        @UserInboxID = NULL,
                        @UserID = @CancellationUserID,
                        @CommunicationTypeID = @CommunicationTypeID,
                        @Email = @CancellationEmailAddress,
                        @CellphoneNumber = '',
                        @Body = @CancellationBody,
                        @IsRead = 0,
                        @CreatedUserID = 0,
                        @CreatedDate = @CreatedDate,
                        @Subject = @CancellationSubject,
                        @UserInboxIDOut = @UserInboxIDOut OUTPUT;
                END
                
                -- Get next cancellation
                FETCH NEXT FROM CancellationCursor INTO 
                    @CancellationRFQID, @CancellationSupplierNumber, @CancellationLegalName, 
                    @CancellationEmailAddress, @CancellationFirstName, @CancellationLastName, 
                    @CancellationUserID, @CancellationMasterContactID, @CancellationTitle, 
                    @CancellationOOsRFQCode, @CancellationOOSName, @CancellationEditDate;
            END
            
            -- Always close and deallocate the cursor within the same code block
            CLOSE CancellationCursor;
            DEALLOCATE CancellationCursor;
        END
    END


	-- 3.3. Send No Quotation Emails
				DECLARE @NoQuotationID INT;
	DECLARE @NoQuotationCursor CURSOR;
	DECLARE @NoQuotationRFQID INT;
	DECLARE @NoQuotationSupplierNumber VARCHAR(100);
	DECLARE @NoQuotationLegalName NVARCHAR(1000);
	DECLARE @NoQuotationEmailAddress NVARCHAR(500);
	DECLARE @NoQuotationFirstName NVARCHAR(200);
	DECLARE @NoQuotationLastName NVARCHAR(200);
	DECLARE @NoQuotationUserID INT;
	DECLARE @NoQuotationMasterContactID INT;
	DECLARE @NoQuotationTitle NVARCHAR(MAX);
	DECLARE @NoQuotationOOsRFQCode NVARCHAR(500);
	DECLARE @NoQuotationOOSName NVARCHAR(500);
	DECLARE @NoQuotationBody NVARCHAR(MAX);
	DECLARE @NoQuotationSubject NVARCHAR(MAX);
-- Check if we have any No Quotation notifications before opening cursor
IF EXISTS (SELECT 1 FROM #NoQuotationNotifications)
BEGIN
    SET @NoQuotationCursor = CURSOR FOR
        SELECT 
            RFQID, SupplierNumber, LegalName, EmailAddress, FirstName, LastName, 
            UserID, MasterContactID, Title, OOsRFQCode, OOSName
        FROM #NoQuotationNotifications;
        
    OPEN @NoQuotationCursor;
    FETCH NEXT FROM @NoQuotationCursor INTO 
        @NoQuotationRFQID, @NoQuotationSupplierNumber, @NoQuotationLegalName, 
        @NoQuotationEmailAddress, @NoQuotationFirstName, @NoQuotationLastName, 
        @NoQuotationUserID, @NoQuotationMasterContactID, @NoQuotationTitle, 
        @NoQuotationOOsRFQCode, @NoQuotationOOSName;
        
    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Create the full email body
        SET @NoQuotationBody = '<table width="900" style="font-family:Verdana; font-size:10pt;" align="left">
        <tr>
            <td>
                <div style="border-width:2px; border-color:gray; border-style:solid;">
                    <div style="margin:15px">
                        <br />'
                        + @ImageHtmlTag +
                        '<br /><br />
                        <div>
                            Dear '+ @NoQuotationFirstName +' ' + @NoQuotationLastName +'
                            <br />
                            <p>  
                                Since no quotations were received from any supplier this RFQ has not been awarded to any supplier by the Organ of State.
                            </p>
                            <p><strong>RFQ Number:</strong> '+ @NoQuotationOOsRFQCode +'</p>
                            <p><strong>RFQ Title:</strong> '+ @NoQuotationTitle +'</p>
                            <p><strong>Organ of State:</strong> '+ @NoQuotationOOSName + '</p>
                            <p>
                                Please login to your CSD account to view more details about the RFQ.
                            </p>
                        </div>
                        <br />
                        <img src="https://secure.csd.gov.za/Images/emailfooter.png" width="900" />
                        <br />
                        <br />
                        <br />
                        <div style="width:100%;background-color:#eeeded;padding:15px;">
                            <center>
                                <p>
                                    <div style="text-align:center;"><b>DISCLAIMER:</b> This email and its contents are subject to our email legal notice which can be viewed at <a href="http://www.treasury.gov.za/Email_Disclaimer.html">Email legal notice</a></div>
                                </p>
                                <p>
                                    If you did not intend to register on the CSD and would like to <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> to CSD system generated emails, 
                                    click on <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> which will enable you to dis-associate yourself from a supplier or Organ of State or to delete a supplier master from the CSD.
                                </p>
                            </center>
                        </div>
                        <br />
                    </div>
                </div>
            </td>
        </tr>
        </table>';
        
        -- Set the email subject
        SET @NoQuotationSubject = @NoQuotationSupplierNumber + ' RFQ Not Awarded: '+ @NoQuotationOOsRFQCode +' '+ CONVERT(VARCHAR(60), GETDATE());
        
        -- Send the email
        EXEC msdb.dbo.sp_send_dbmail 
            @profile_name = 'DBMail', 
            @recipients = @NoQuotationEmailAddress,
            @subject = @NoQuotationSubject,
            @body = @NoQuotationBody,
            @body_format = 'HTML';
        
        -- Add to user inbox if applicable
        IF @NoQuotationUserID IS NOT NULL
        BEGIN
            EXEC AddUpdateUserInbox 
                @UserInboxID = NULL,
                @UserID = @NoQuotationUserID,
                @CommunicationTypeID = @CommunicationTypeID,
                @Email = @NoQuotationEmailAddress,
                @CellphoneNumber = '',
                @Body = @NoQuotationBody,
                @IsRead = 0,
                @CreatedUserID = 0,
                @CreatedDate = @CreatedDate,
                @Subject = @NoQuotationSubject,
                @UserInboxIDOut = @UserInboxIDOut OUTPUT;
        END
        
        -- Get next no quotation notification
        FETCH NEXT FROM @NoQuotationCursor INTO 
            @NoQuotationRFQID, @NoQuotationSupplierNumber, @NoQuotationLegalName, 
            @NoQuotationEmailAddress, @NoQuotationFirstName, @NoQuotationLastName, 
            @NoQuotationUserID, @NoQuotationMasterContactID, @NoQuotationTitle, 
            @NoQuotationOOsRFQCode, @NoQuotationOOSName;
    END
    
    CLOSE @NoQuotationCursor;
    DEALLOCATE @NoQuotationCursor;
END
	
	-- 3.4. Send Awarded Emails
	DECLARE @AwardedID INT;
	DECLARE @AwardedCursor CURSOR;
	DECLARE @AwardedRFQID INT;
	DECLARE @AwardedSupplierNumber VARCHAR(100);
	DECLARE @AwardedLegalName NVARCHAR(1000);
	DECLARE @AwardedEmailAddress NVARCHAR(500);
	DECLARE @AwardedFirstName NVARCHAR(200);
	DECLARE @AwardedLastName NVARCHAR(200);
	DECLARE @AwardedUserID INT;
	DECLARE @AwardedMasterContactID INT;
	DECLARE @AwardedTitle NVARCHAR(MAX);
	DECLARE @AwardedOOsRFQCode NVARCHAR(500);
	DECLARE @AwardedOOSName NVARCHAR(500);
	DECLARE @AwardedBody NVARCHAR(MAX);
	DECLARE @AwardedSubject NVARCHAR(MAX);
	
	SET @AwardedCursor = CURSOR FOR
		SELECT 
			RFQID, SupplierNumber, LegalName, EmailAddress, FirstName, LastName, 
			UserID, MasterContactID, Title, OOsRFQCode, OOSName
		FROM #AwardedNotifications;
		
	OPEN @AwardedCursor;
	FETCH NEXT FROM @AwardedCursor INTO 
		@AwardedRFQID, @AwardedSupplierNumber, @AwardedLegalName, 
		@AwardedEmailAddress, @AwardedFirstName, @AwardedLastName, 
		@AwardedUserID, @AwardedMasterContactID, @AwardedTitle, 
		@AwardedOOsRFQCode, @AwardedOOSName;
		
	WHILE @@FETCH_STATUS = 0
	BEGIN
		-- Create the full email body
		SET @AwardedBody = '<table width="900" style="font-family:Verdana; font-size:10pt;" align="left">
		<tr>
			<td>
				<div style="border-width:2px; border-color:gray; border-style:solid;">
					<div style="margin:15px">
						<br />'
						+ @ImageHtmlTag +
						'<br /><br />
						<div>
							Dear '+ @AwardedFirstName +' ' + @AwardedLastName +'
							<br />
							<p>  
								The RFQ has not been awarded to any supplier by the Organ of State.
							</p>
							<p><strong>RFQ Number:</strong> '+ @AwardedOOsRFQCode +'</p>
							<p><strong>RFQ Title:</strong> '+ @AwardedTitle +'</p>
							<p><strong>Organ of State:</strong> '+ @AwardedOOSName + '</p>
							<p>
								Please login to your CSD account to view more details about the RFQ.
							</p>
						</div>
						<br />
						<img src="https://uat.csd.gov.za/Images/emailfooter.png" width="900" />
						<br />
						<br />
						<br />
						<div style="width:100%;background-color:#eeeded;padding:15px;">
							<center>
								<p>
									<div style="text-align:center;"><b>DISCLAIMER:</b> This email and its contents are subject to our email legal notice which can be viewed at <a href="http://www.treasury.gov.za/Email_Disclaimer.html">Email legal notice</a></div>
								</p>
								<p>
									If you did not intend to register on the CSD and would like to <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> to CSD system generated emails, 
									click on <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> which will enable you to dis-associate yourself from a supplier or Organ of State or to delete a supplier master from the CSD.
								</p>
							</center>
						</div>
						<br />
					</div>
				</div>
			</td>
		</tr>
		</table>';
		
		-- Set the email subject
		SET @AwardedSubject = @AwardedSupplierNumber + ' RFQ Not Awarded: '+ @AwardedOOsRFQCode +' '+ CONVERT(VARCHAR(60), GETDATE());
		
		-- Send the email
		EXEC msdb.dbo.sp_send_dbmail 
			@profile_name = 'DBMail', 
			@recipients = @AwardedEmailAddress,
			@subject = @AwardedSubject,
			@body = @AwardedBody,
			@body_format = 'HTML';
		
		-- Add to user inbox if applicable
		IF @AwardedUserID IS NOT NULL
		BEGIN
			EXEC AddUpdateUserInbox 
				@UserInboxID = NULL,
				@UserID = @AwardedUserID,
				@CommunicationTypeID = @CommunicationTypeID,
				@Email = @AwardedEmailAddress,
				@CellphoneNumber = '',
				@Body = @AwardedBody,
				@IsRead = 0,
				@CreatedUserID = 0,
				@CreatedDate = @CreatedDate,
				@Subject = @AwardedSubject,
				@UserInboxIDOut = @UserInboxIDOut OUTPUT;
		END
		
		-- Get next awarded notification
		FETCH NEXT FROM @AwardedCursor INTO 
			@AwardedRFQID, @AwardedSupplierNumber, @AwardedLegalName, 
			@AwardedEmailAddress, @AwardedFirstName, @AwardedLastName, 
			@AwardedUserID, @AwardedMasterContactID, @AwardedTitle, 
			@AwardedOOsRFQCode, @AwardedOOSName;
	END
	
	CLOSE @AwardedCursor;
	DEALLOCATE @AwardedCursor;
	
	-- 3.5. Send Not Awarded Emails
	DECLARE @NotAwardedID INT;
	DECLARE @NotAwardedCursor CURSOR;
	DECLARE @NotAwardedRFQID INT;
	DECLARE @NotAwardedSupplierNumber VARCHAR(100);
	DECLARE @NotAwardedLegalName NVARCHAR(1000);
	DECLARE @NotAwardedEmailAddress NVARCHAR(500);
	DECLARE @NotAwardedFirstName NVARCHAR(200);
	DECLARE @NotAwardedLastName NVARCHAR(200);
	DECLARE @NotAwardedUserID INT;
	DECLARE @NotAwardedMasterContactID INT;
	DECLARE @NotAwardedTitle NVARCHAR(MAX);
	DECLARE @NotAwardedOOsRFQCode NVARCHAR(500);
	DECLARE @NotAwardedOOSName NVARCHAR(500);
	DECLARE @NotAwardedBody NVARCHAR(MAX);
	DECLARE @NotAwardedSubject NVARCHAR(MAX);
	
	SET @NotAwardedCursor = CURSOR FOR
		SELECT 
			RFQID, SupplierNumber, LegalName, EmailAddress, FirstName, LastName, 
			UserID, MasterContactID, Title, OOsRFQCode, OOSName
		FROM #NotAwardedNotifications;
		
	OPEN @NotAwardedCursor;
	FETCH NEXT FROM @NotAwardedCursor INTO 
		@NotAwardedRFQID, @NotAwardedSupplierNumber, @NotAwardedLegalName, 
		@NotAwardedEmailAddress, @NotAwardedFirstName, @NotAwardedLastName, 
		@NotAwardedUserID, @NotAwardedMasterContactID, @NotAwardedTitle, 
		@NotAwardedOOsRFQCode, @NotAwardedOOSName;
		
	WHILE @@FETCH_STATUS = 0
	BEGIN
		-- Create the full email body
		SET @NotAwardedBody = '<table width="900" style="font-family:Verdana; font-size:10pt;" align="left">
		<tr>
			<td>
				<div style="border-width:2px; border-color:gray; border-style:solid;">
					<div style="margin:15px">
						<br />'
						+ @ImageHtmlTag +
						'<br /><br />
						<div>
							Dear '+ @NotAwardedFirstName +' ' + @NotAwardedLastName +'
							<br />
							<p>  
								The RFQ has not been awarded to any supplier by the Organ of State.
							</p>
							<p><strong>RFQ Number:</strong> '+ @NotAwardedOOsRFQCode +'</p>
							<p><strong>RFQ Title:</strong> '+ @NotAwardedTitle +'</p>
							<p><strong>Organ of State:</strong> '+ @NotAwardedOOSName + '</p>
							<p>
								Please login to your CSD account to view more details about the RFQ.
							</p>
						</div>
						<br />
						<img src="https://uat.csd.gov.za/Images/emailfooter.png" width="900" />
						<br />
						<br />
						<br />
						<div style="width:100%;background-color:#eeeded;padding:15px;">
							<center>
								<p>
									<div style="text-align:center;"><b>DISCLAIMER:</b> This email and its contents are subject to our email legal notice which can be viewed at <a href="http://www.treasury.gov.za/Email_Disclaimer.html">Email legal notice</a></div>
								</p>
								<p>
									If you did not intend to register on the CSD and would like to <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> to CSD system generated emails, 
									click on <a href="https://secure.csd.gov.za/Account/Login">unsubscribe</a> which will enable you to dis-associate yourself from a supplier or Organ of State or to delete a supplier master from the CSD.
								</p>
							</center>
						</div>
						<br />
					</div>
				</div>
			</td>
		</tr>
		</table>';
		
		-- Set the email subject
		SET @NotAwardedSubject = @NotAwardedSupplierNumber + ' RFQ Not Awarded: '+ @NotAwardedOOsRFQCode +' '+ CONVERT(VARCHAR(60), GETDATE());
		
		-- Send the email
		EXEC msdb.dbo.sp_send_dbmail 
			@profile_name = 'DBMail', 
			@recipients = @NotAwardedEmailAddress,
			@subject = @NotAwardedSubject,
			@body = @NotAwardedBody,
			@body_format = 'HTML';
		
		-- Add to user inbox if applicable
		IF @NotAwardedUserID IS NOT NULL
		BEGIN
			EXEC AddUpdateUserInbox 
				@UserInboxID = NULL,
				@UserID = @NotAwardedUserID,
				@CommunicationTypeID = @CommunicationTypeID,
				@Email = @NotAwardedEmailAddress,
				@CellphoneNumber = '',
				@Body = @NotAwardedBody,
				@IsRead = 0,
				@CreatedUserID = 0,
				@CreatedDate = @CreatedDate,
				@Subject = @NotAwardedSubject,
				@UserInboxIDOut = @UserInboxIDOut OUTPUT;
		END
		
		-- Get next not awarded notification
		FETCH NEXT FROM @NotAwardedCursor INTO 
			@NotAwardedRFQID, @NotAwardedSupplierNumber, @NotAwardedLegalName, 
			@NotAwardedEmailAddress, @NotAwardedFirstName, @NotAwardedLastName, 
			@NotAwardedUserID, @NotAwardedMasterContactID, @NotAwardedTitle, 
			@NotAwardedOOsRFQCode, @NotAwardedOOSName;
	END
	
	CLOSE @NotAwardedCursor;
	DEALLOCATE @NotAwardedCursor;
	
	-- ===================================================================
	-- PART 4: Clean up temporary tables
	-- ===================================================================
	IF OBJECT_ID('tempdb..#AuthorisedToOpen') IS NOT NULL
		DROP TABLE #AuthorisedToOpen;
		
	IF OBJECT_ID('tempdb..#OpenToClosed') IS NOT NULL
		DROP TABLE #OpenToClosed;
		
	IF OBJECT_ID('tempdb..#NoQuotationRFQs') IS NOT NULL
		DROP TABLE #NoQuotationRFQs;
		
	IF OBJECT_ID('tempdb..#AwardedExpired') IS NOT NULL
		DROP TABLE #AwardedExpired;
		
	IF OBJECT_ID('tempdb..#NotAwardedExpired') IS NOT NULL
		DROP TABLE #NotAwardedExpired;
		
	IF OBJECT_ID('tempdb..#CancelledExpired') IS NOT NULL
		DROP TABLE #CancelledExpired;

	IF OBJECT_ID('tempdb..#Cancelled') IS NOT NULL
		DROP TABLE #Cancelled;

	IF OBJECT_ID('tempdb..#CancelledNotAuth') IS NOT NULL
		DROP TABLE #CancelledNotAuth;

	IF OBJECT_ID('tempdb..#ClosedAndCancelledNotAuthRFQs') IS NOT NULL
		DROP TABLE #ClosedAndCancelledNotAuthRFQs;

	IF OBJECT_ID('tempdb..#CancelledAfterClosing') IS NOT NULL
		DROP TABLE #CancelledAfterClosing;
		
	IF OBJECT_ID('tempdb..#InvitationNotifications') IS NOT NULL
		DROP TABLE #InvitationNotifications;
		
	IF OBJECT_ID('tempdb..#CancellationNotifications') IS NOT NULL
		DROP TABLE #CancellationNotifications;
		
	IF OBJECT_ID('tempdb..#NoQuotationNotifications') IS NOT NULL
		DROP TABLE #NoQuotationNotifications;
		
	IF OBJECT_ID('tempdb..#AwardedNotifications') IS NOT NULL
		DROP TABLE #AwardedNotifications;
		
	IF OBJECT_ID('tempdb..#NotAwardedNotifications') IS NOT NULL
		DROP TABLE #NotAwardedNotifications;
	
		-- Commit the transaction if everything was successful
		COMMIT TRANSACTION;
		
	END TRY
	BEGIN CATCH
		DECLARE @ErrorNumber INT;
		DECLARE @ErrorLine INT;
		DECLARE @ErrorMessage NVARCHAR(4000);
		DECLARE @ErrorSeverity INT;
		DECLARE @ErrorState INT;
		-- An error occurred, get the error details
		SELECT 
			@ErrorNumber = ERROR_NUMBER(),
			@ErrorSeverity = ERROR_SEVERITY(),
			@ErrorState = ERROR_STATE(),
			@ErrorLine = ERROR_LINE(),
			@ErrorMessage = ERROR_MESSAGE();
			
		-- If a transaction is in progress, roll it back
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
			
		-- Log the error details to a table - you can configure this based on your needs
		-- INSERT INTO [dbo].[ErrorLog] (ErrorNumber, ErrorSeverity, ErrorState, ErrorLine, ErrorMessage, ErrorTime)
		-- VALUES (@ErrorNumber, @ErrorSeverity, @ErrorState, @ErrorLine, @ErrorMessage, GETDATE());
		
		-- Optionally, we can re-throw the error
		RAISERROR('An error occurred processing RFQ notifications. Error: %s (Line: %d)', 
				 16, -- Severity
				 1,  -- State
				 @ErrorMessage, @ErrorLine);
	END CATCH
	END
GO
