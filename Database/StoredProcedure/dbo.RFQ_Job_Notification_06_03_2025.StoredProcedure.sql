USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RFQ_Job_Notification_06_03_2025]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	Selects the supplier whose BBBEE certificates are about to expire and send emails 
-- =================================================================================================== 
CREATE   PROCEDURE [dbo].[RFQ_Job_Notification_06_03_2025]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
 BEGIN
 
	SET NOCOUNT ON;
 
	 /**********************************************************************************
	***  Select the suppliers and contacts details to notify about certificate expiry
	***********************************************************************************/ 
	DECLARE @DatabaseName NVARCHAR(128);
    DECLARE @ServerName NVARCHAR(128);
	DECLARE @ImageHtmlTag NVARCHAR(128) = '<img src="https://uat.csd.gov.za/Images/EmailBanner.jpg" width="900" />';
	Declare @OpenStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Open')
 	Declare @CreatedStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Created')
 	Declare @AuthorisedStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[EventCode] = 'Status_Authorised')
	Declare @CancelledStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Cancelled')
	Declare @ClosedStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Closed')
	Declare @AwardedStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Awarded')
	Declare @NotWardedStatus int = (select MDRFQStatusID from MDRFQStatus where EventCode = 'Status_NotAwarded')
	
	Declare @SendToInbox bit = 0

	Declare @BatchUserID int = (Select top 1 c.UserID from ContactDetails c where c.Email = 'csd.rfqbatch@treasury.gov.za') 
	
	print @OpenStatus
	print @CreatedStatus
	print @CancelledStatus
	print @ClosedStatus

	-- Get the current database name
    SET @DatabaseName = DB_NAME();

   SET @ServerName = LOWER(@@SERVERNAME);

-- Check if the database and server names match the expected values and assign the appropriate tag
	IF @ServerName = LOWER('DEVCSDSQLV1\SQL2012')
	BEGIN
		SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerDev.jpg" width="900" />';
	END
	ELSE IF @ServerName = LOWER('UATCsdSqlV2\SQL2012')
	BEGIN
		SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerUat.jpg" width="900" />';
	END
		ELSE IF @ServerName = LOWER('TESTCsdSqlV2\SQL2012') OR @ServerName = LOWER('TESTCsdSqlV1\SQL2012')
	BEGIN
		SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerTest.jpg" width="900" />';
	END

	PRINT 'Server ' + @ServerName

	--Prepare user inbox
	 	/****************************************************************************
	**************        Now Add to user inbox
	*****************************************************************************/ 
	DECLARE @CommunicationTypeID int  = (Select top 1 t.CommunicationTypeID from MDCommunicationType  t where t.Code = '01')
	DECLARE @CreatedDate DateTime  = GETDate()
	DECLARE @UserInboxIDOut uniqueidentifier  = null

	select  
		ROW_NUMBER() over(order by s.RFQID) as rowNumber,
		s.[RFQID]
      ,[OOSPublisherID]
      ,[OOsRFQCode]
      ,[CSDRFQCode]
      ,[Title]
      ,[RFQDistributorUserID]
      ,[GeneralInformation]
      ,[StartDate]
      ,[ClosingDate]
      ,s.[CreatedDate]
      ,s.[EditUserID]
      ,s.[EditDate]
      ,s.[Deleted]
      ,(select top 1 UserID from ContactDetails where Email = d.EmailAddress) as [CreatedUserID]
      ,[EnquiryEmail]
      ,[MDRFQStatusID],
      --,[CancellationReason],
	  d.EmailAddress,
	  d.Surname,
	  d.SupplierNumber,
	  d.[Name], 
	  d.[LegalName],
	  md.[Name] as OOSName,
	  d.DateEmailSentOnOpen,
	  d.DateEmailSentOnClose,
	  d.DateEmailSentOnCancel,
	  d.[LinkSupplierRFQID],
	  s.[ValidityDate],
	  d.[Awarded],
	  d.[DateEmailSentOnAwarded],
	  d.[DateEmailSentOnNotAwarded],
	  d.[ResponseReceived],
	  s.MDRFQAuthoriserStatusID,
	  s.IsThereBriefingSession
	  into #rfqs
		from [RFQ] s 
		INNER JOIN [LinkSupplierRFQ] d on d.RFQID = s.RFQID 
		inner join [MDGovernmentType] md on s.OOSPublisherID= md.GovernmentTypeID
		where [MDRFQStatusID] <> @ClosedStatus
		AND (d.UnInvited = 0 or d.UnInvited IS NULL)
		order by s.RFQID
	-- Link Notifications 
	
   
	/****************************************************************************
	**************        Now go through the select suppliers and send emails
	*****************************************************************************/  
	declare @index int =0, @max int

	set @max = (select max(rowNumber) from #rfqs)

	print @max
	while(@index < @max)
		begin

			set @index = @index + 1
 
			DECLARE @rowNumber int 
			DECLARE @StartDate datetime 
			DECLARE @ClosingDate datetime 
			DECLARE @EditDate datetime 
			DECLARE @MDRFQStatusID int 
			DECLARE @MDRFQAuthoriserStatusID int 
			DECLARE @RFQID int 
			DECLARE @IssuedBy VARCHAR(200) 
			DECLARE @FirstName VARCHAR(200) 
			DECLARE @LastName VARCHAR(200) 
			DECLARE @EmailAddress VARCHAR(200) 
			DECLARE @UserID int = null
			DECLARE @RemainingDaysBeforeExpiry VARCHAR(200) = null
			declare @Title varchar(max)
			declare @SupplierNumber varchar(max)
			declare @LegalName varchar(1000)
			declare @GeneralInformation varchar(1000)
			declare @OOsRFQCode varchar(500)
			declare @CSDRFQCode uniqueidentifier
			declare @OOSName varchar(1000)
			declare @DateEmailSentOnOpen datetime
			declare @DateEmailSentOnClose datetime
			declare @DateEmailSentOnCancel datetime
			declare @LinkSupplierRFQID int
			declare @MasterContactID int
			declare @ValidityDate datetime
			declare @Awarded bit
			declare @DateEmailSentOnAwarded datetime
			declare @DateEmailSentOnNotAwarded datetime
			declare @ResponseReceived bit
			declare @SubmittedQuotationCount int = 0
			declare @IsThereBriefingSessionStr varchar(10)
			
			--declare @SupplierNumber varchar(1000)
			select 
				@rowNumber = rowNumber
				,@StartDate = StartDate
				,@ClosingDate  = ClosingDate
				,@EditDate  = EditDate
				,@MDRFQStatusID  = isnull(MDRFQStatusID,@OpenStatus)
				,@MDRFQAuthoriserStatusID = MDRFQAuthoriserStatusID
				,@RFQID  = RFQID,
				@FirstName = [Name],
				@LastName = Surname,
				@EmailAddress = EmailAddress,
				@Title = Title,
				@SupplierNumber = SupplierNumber,
				@Userid= CreatedUserID,
				@LegalName= LegalName,
				@GeneralInformation =GeneralInformation,
				@OOsRFQCode = isnull(OOsRFQCode,''),
				@CSDRFQCode = CSDRFQCode,
				@OOSName = OOSName,
				@DateEmailSentOnOpen =DateEmailSentOnOpen,
				@DateEmailSentOnClose =DateEmailSentOnClose,
				 @DateEmailSentOnCancel=DateEmailSentOnCancel,
				 @LinkSupplierRFQID = LinkSupplierRFQID,
				 @SupplierNumber = SupplierNumber,
				 @ValidityDate = ValidityDate,
				@Awarded = Awarded,
			    @DateEmailSentOnAwarded = DateEmailSentOnAwarded,
			    @DateEmailSentOnNotAwarded = DateEmailSentOnNotAwarded,
				@ResponseReceived = ResponseReceived,
				@IsThereBriefingSessionStr =  (case IsThereBriefingSession when 1 then 'Yes' else 'No' end) 
			from #rfqs
			where @index = rowNumber

			select @SubmittedQuotationCount = count(l.SupplierNumber)
			from LinkSupplierRFQ l 
			inner join RFQ r on l.RFQID = r.RFQID
			where l.RFQID = @RFQID
			and l.MDRFQItemDetailQuotationStatusID = 2
		
			
	/*********************************************************************************************
	**************        Prepare the email 
	**********************************************************************************************/ 
	
  select 
  ROW_NUMBER() over(order by MC.EmailAddress) as rowNumber,
  MC.EmailAddress,
  MC.[Name],MC.Surname, MC.MasterContactID,
  (select top 1 UserID from ContactDetails where Email = MC.EmailAddress) as UserID
  into #Email
  from LinkMasterContactType lmc
  inner join 
  MasterContact MC on MC.MasterContactID = lmc.MasterContactID 
  inner join 
  LinkMasterSupplierContact L on L.MasterContactID = MC.MasterContactID
  inner join 
  MasterSupplierIdentification F on F.MasterSupplierIdentificationID = L.MasterSupplierID
  inner join
  [dbo].[MDContactType] TP on TP.ContactTypeID = lmc.ContactTypeID
  where TP.EventCode = 'TYPE_BID_OFFICE' and F.SupplierNumber = @SupplierNumber
  order by MC.EmailAddress

  declare @index2 int =0, @max2 int
  set @max2 = (select max(rowNumber) from #Email)

while(@index2 < @max2)
BEGIN
			set @index2 = @index2 + 1

			select @EmailAddress= EmailAddress,
			@FirstName = [Name],
			@LastName = Surname,
			@UserID = UserID,
			@MasterContactID = MasterContactID
			from #Email
			where @index2 = rowNumber

			declare @body varchar(max) = '';


			declare @message1 varchar(max)='';
			declare @message2 varchar(max)='';
			declare @message3 varchar(max)='';
			declare @message4 varchar(max)='';
			declare @message5 varchar(max)='';
			declare @message varchar(max)='';
			declare @subject1 varchar(max)='';
			declare @subject2 varchar(max)='';
			declare @subject3 varchar(max)='';
			declare @subject_Prefix varchar(max)='';

			Set @message1 = '<p> You are invited to participate in this RFQ process as a potential supplier - '+ @LegalName + '.</p>' -- @Title;
			set @message1 =@message1 + '<p><strong> RFQ Number:</strong> '+ @OOsRFQCode + '<br/></p>'
			set @message1 =@message1 + '<p><strong> RFQ Title:</strong> '+ @Title + '<br/></p>'
			set @message1 =@message1 + '<p><strong> RFQ Description:</strong><br/> '
			set @message1 =@message1 + @GeneralInformation  + '</p>'
			set @message1 =@message1 + '        <table style="border-width:1px; border-color:gray; border-style:solid;">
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
                    <th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + @OOSname + '</th>
                    <th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT ( @StartDate, 'dd-MM-yyyy HH:mm') + '</th>
                    <th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT ( @ClosingDate , 'dd-MM-yyyy HH:mm') + '</th>
					<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT ( @ValidityDate , 'dd-MM-yyyy') + '</th>
					<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + @IsThereBriefingSessionStr + '</th>
                </tr>
            </tbody>
        </table>'

			set @message1 =@message1 + '<p><strong>Please Note: </strong>The RFQ validity date begins after the closing date.</p> '


            set @subject1 = 'RFQ Invitation - '

			Set @message2 =''--asked to remove Remove closed RFQ notification  Bug 11899: 'This request for quotation is now closed.'+ @Title;
			Set @message3 = 'We regret to inform you that the following RFQ has been cancelled:'
			set @message3 =@message3 + '<p><strong> Organ of state:</strong> '+ @OOSName + '<br/>'
			set @message3 =@message3 + '<strong>Title:</strong> '+ @Title +' <br/>'
			set @message3 =@message3 + '<strong>RFQ Number:</strong> '+ @OOsRFQCode  + '<br/>'
			set @message3 =@message3 + '<strong>Cancellation Date: '+ FORMAT ( @EditDate , 'dd-MM-yyyy HH:mm')  + '</strong></p>'
			set @subject2 = 'RFQ Cancellation: '

			declare @diff int
			 
			print @MDRFQStatusID
			print @CreatedStatus
			if @MDRFQStatusID = @AuthorisedStatus 
			begin
				--print 'Created status (2) to open (1)'
				set @diff = (DATEDIFF(HOUR,GETDATE(),@StartDate ) )
				 
				if GETDATE() > @StartDate and @DateEmailSentOnOpen is null  
				begin
					print 'Sending Email - '+ @EmailAddress
					print 'RFQ is now open'
				    set @subject_Prefix = @subject1
					set @message = @message1

					set @SendToInbox = 1
					 
					update LinkSupplierRFQ set DateEmailSentOnOpen = GETDATE() where LinkSupplierRFQID= @LinkSupplierRFQID

					insert into LinkRFQInvitationRecipient (RFQID, MasterContactID, EditDate, SupplierNumber) values (@RFQID, @MasterContactID, GETDATE(), @SupplierNumber)
					  
				end
			end

			
			if(@MDRFQStatusID = @OpenStatus)
			begin 
				if GETDATE() > @ClosingDate and @DateEmailSentOnClose is null  
				begin
				/* set status to closed*/
				print 'RFQ is now closed'
					set @message = @message2
					set @SendToInbox = 1
					update LinkSupplierRFQ set DateEmailSentOnClose = GETDATE() where LinkSupplierRFQID= @LinkSupplierRFQID 

				end

				IF GETDATE() > @ClosingDate
				BEGIN
					-----Update RFQ Supplier Quotation status--------

					Update LinkRFQSupplierItemDetail
					set MDRFQItemDetailQuotationStatusID = 4
					where RFQID = @RFQID
					and SupplierNumber = @SupplierNumber
					and (MDRFQItemDetailQuotationStatusID = 1)

					Update LinkSupplierRFQ 
					set MDRFQItemDetailQuotationStatusID = 4
					where RFQID = @RFQID
					and SupplierNumber = @SupplierNumber
					and (MDRFQItemDetailQuotationStatusID = 1)

				   -----Update RFQ Supplier Quotation status--------
				END

				--open date has been updated, resend invitation
				Declare @DateEdited datetime = (select top 1 (EditDate) from LinkRFQInvitationRecipient where MasterContactID = @MasterContactID and RFQID = @RFQID)

				set @diff = (DATEDIFF(HOUR,GETDATE(),@EditDate ) ) 

				declare @ID int = (select count(MasterContactID) from LinkRFQInvitationRecipient where RFQID = @RFQID and MasterContactID = @MasterContactID)

				if SUBSTRING( convert(varchar, @EditDate, 20), 1,16) > SUBSTRING( convert(varchar, @DateEdited, 20), 1,16) or @ID = 0
				begin
				/* set status to closed*/
				print 'Updated RFQ'
				    set @subject_Prefix = @subject1
					set @message = @message1 
					set @SendToInbox = 1

					if @ID = 0
					begin
						print 'Sending Email - '+ @EmailAddress
					    insert into LinkRFQInvitationRecipient (RFQID, MasterContactID, EditDate, SupplierNumber) values (@RFQID, @MasterContactID, GETDATE(), @SupplierNumber)
						update LinkSupplierRFQ set DateEmailSentOnOpen = GETDATE() where LinkSupplierRFQID= @LinkSupplierRFQID
					end
					update LinkRFQInvitationRecipient set EditDate = GETDATE() where MasterContactID = @MasterContactID
				end
			end

			if(@MDRFQStatusID = @CancelledStatus)
			begin
				if @DateEmailSentOnCancel is null and @DateEmailSentOnOpen is not null  
				begin
				    set @subject_Prefix = @subject2
					set @message = @message3
					set @SendToInbox = 1
					update LinkSupplierRFQ set DateEmailSentOnCancel = GETDATE() where LinkSupplierRFQID= @LinkSupplierRFQID
				end
			end

         IF (@MDRFQStatusID = @OpenStatus OR @MDRFQStatusID = @CancelledStatus) --chesa
				AND @MDRFQAuthoriserStatusID IS NULL
				AND GETDATE() > @ClosingDate
				AND @SubmittedQuotationCount = 0
			BEGIN

				update LinkSupplierRFQ set DateEmailSentOnAwarded = GETDATE() where LinkSupplierRFQID= @LinkSupplierRFQID
										/*********************************************************************************************
					**************        Prepare the email 
					**********************************************************************************************/ 
			 SET @body = '<table width="900" style="font-family:Verdana; font-size:10pt;" align="left">
		<tr>
			<td>
				<div style="border-width:2px; border-color:gray; border-style:solid;">
					<div style="margin:15px">
						<br />'
						+
						@ImageHtmlTag
						+'<br /><br />

						<div>
							Dear '+ @FirstName +' ' + @LastName +'
							<br />
							<p>  
								 Since no quotations were received from any supplier this RFQ has not been awarded to any supplier by the Organ of State.
							</p>
							<p><strong>RFQ Number:</strong> '+ @OOsRFQCode +'</p>
						    <p><strong>RFQ Title:</strong> '+ @Title +'</p>
							<p><strong>Organ of State:</strong> '+ @OOSName + '</p>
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
	</table>
	 ' 

	 		declare @NoQuotationNotAwardedSubject varchar(100) = @SupplierNumber + ' RFQ Not Awarded: '+ @OOsRFQCode +' '+ convert(varchar(60),getdate());
			EXEC msdb.dbo.sp_send_dbmail 
			 -- @from_address = 'CSD Team<csd.support@treasury.gov.za>',
			@profile_name = 'DBMail', 
			@recipients= @EmailAddress,
			@subject = @NoQuotationNotAwardedSubject,
			@body = @body,
			@body_format = 'HTML'


		IF @UserID IS NOT NULL
		BEGIN
			exec AddUpdateUserInbox 
				 @UserInboxID = null
				,@UserID = @UserID
				,@CommunicationTypeID = @CommunicationTypeID
				,@Email = @EmailAddress
				,@CellphoneNumber = ''
				,@Body = @body
				,@IsRead = 0
				,@CreatedUserID = 0
				,@CreatedDate = @CreatedDate
				,@Subject = @NoQuotationNotAwardedSubject
				,@UserInboxIDOut = @UserInboxIDOut
		 END
	END

		   IF @MDRFQStatusID = @AwardedStatus
				AND @DateEmailSentOnAwarded IS NULL
				AND @DateEmailSentOnNotAwarded IS NULL
				AND @MDRFQAuthoriserStatusID IS NULL
				AND @Awarded = 1
			BEGIN
				IF GETDATE() > @ValidityDate 
				BEGIN

				update LinkSupplierRFQ set DateEmailSentOnAwarded = GETDATE() where LinkSupplierRFQID= @LinkSupplierRFQID
										/*********************************************************************************************
					**************        Prepare the email 
					**********************************************************************************************/ 
			 SET @body = '<table width="900" style="font-family:Verdana; font-size:10pt;" align="left">
		<tr>
			<td>
				<div style="border-width:2px; border-color:gray; border-style:solid;">
					<div style="margin:15px">
						<br />

						'+ @ImageHtmlTag +'
						
						<br /><br />

						<div>
							Dear '+ @FirstName +' ' + @LastName +'
							<br />
							<p>  
								 The RFQ has not been awarded to any supplier by the Organ of State.
							</p>
							<p><strong>RFQ Number:</strong> '+ @OOsRFQCode +'</p>
						    <p><strong>RFQ Title:</strong> '+ @Title +'</p>
							<p><strong>Organ of State:</strong> '+ @OOSName + '</p>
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
	</table>
	 ' 

	 		declare @AwardedSubject varchar(100) = @SupplierNumber + ' RFQ Not Awarded: '+ @OOsRFQCode +' '+ convert(varchar(60),getdate());
			EXEC msdb.dbo.sp_send_dbmail 
			 -- @from_address = 'CSD Team<csd.support@treasury.gov.za>',
			@profile_name = 'DBMail', 
			@recipients= @EmailAddress,
			@subject = @AwardedSubject,
			@body = @body,
			@body_format = 'HTML'


		IF @UserID IS NOT NULL
		BEGIN
			exec AddUpdateUserInbox 
				 @UserInboxID = null
				,@UserID = @UserID
				,@CommunicationTypeID = @CommunicationTypeID
				,@Email = @EmailAddress
				,@CellphoneNumber = ''
				,@Body = @body
				,@IsRead = 0
				,@CreatedUserID = 0
				,@CreatedDate = @CreatedDate
				,@Subject = @AwardedSubject
				,@UserInboxIDOut = @UserInboxIDOut
		 END

				END
			END
			
		   IF @MDRFQStatusID = @AwardedStatus
				AND @DateEmailSentOnAwarded IS NULL
				AND @DateEmailSentOnNotAwarded IS NULL
				AND @MDRFQAuthoriserStatusID IS NULL
				AND (@Awarded = 0 OR @Awarded IS NULL)
			BEGIN
				IF GETDATE() > @ValidityDate 
				BEGIN
					update LinkSupplierRFQ set DateEmailSentOnNotAwarded = GETDATE() where LinkSupplierRFQID= @LinkSupplierRFQID
					/*********************************************************************************************
					**************        Prepare the email 
					**********************************************************************************************/ 
			 SET @body = '<table width="900" style="font-family:Verdana; font-size:10pt;" align="left">
		<tr>
			<td>
				<div style="border-width:2px; border-color:gray; border-style:solid;">
					<div style="margin:15px">
						<br />

						'+@ImageHtmlTag+'
						<br /><br />

						<div>
							Dear '+ @FirstName +' ' + @LastName +'
							<br />
							<p>  
								 The RFQ has not been awarded to any supplier by the Organ of State.
							</p>
							<p><strong>RFQ Number:</strong> '+ @OOsRFQCode +'</p>
						    <p><strong>RFQ Title:</strong> '+ @Title +'</p>
							<p><strong>Organ of State:</strong> '+ @OOSName + '</p>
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
	</table>
	 ' 
			declare @notAwardedSubject varchar(100) = @SupplierNumber + ' RFQ Not Awarded: '+ @OOsRFQCode +' '+ convert(varchar(60),getdate());
			
			EXEC msdb.dbo.sp_send_dbmail 
			 -- @from_address = 'CSD Team<csd.support@treasury.gov.za>',
			@profile_name = 'DBMail',--@email_profile_name, 
			@recipients= @EmailAddress,
			@subject =  @notAwardedSubject,
			@body = @body,
			@body_format = 'HTML'


		IF @UserID IS NOT NULL
		BEGIN
			exec AddUpdateUserInbox 
				 @UserInboxID = null
				,@UserID = @UserID
				,@CommunicationTypeID = @CommunicationTypeID
				,@Email = @EmailAddress
				,@CellphoneNumber = ''
				,@Body = @body
				,@IsRead = 0
				,@CreatedUserID = 0
				,@CreatedDate = @CreatedDate
				,@Subject = @notAwardedSubject
				,@UserInboxIDOut = @UserInboxIDOut
		 END

				END
			END

   
		if(@message='')
		begin
			continue
		end



		 SET @body = '<table width="900" style="font-family:Verdana; font-size:10pt;">
		<tr>
			<td>
				<div style="border-width:2px; border-color:gray; border-style:solid;">
					<div style="margin:15px">
						<br />

						'+@ImageHtmlTag+'
						<br /><br />

						<div>
							Dear '+ @FirstName +' ' + @LastName +'
							<br />
							<br />
							<p> 
								'+ @message +'
							</p>' 
							IF @message LIKE '%' + 'You are invited to participate' + '%'
							  BEGIN
							    set @body = @body + 
							    '<p>
							         To view more details about this RFQ, please login to your CSD account.
							     </p>'							   
							  END
							ELSE
							  BEGIN
							    set @body = @body +
							    '<p>
							         Please log into your CSD account to view the RFQ details.
							    </p>'
							  END
						set @body = @body +
						
					   '</div>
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
	</table>
	 ' 
	/***********************************************************
	**************        END preparing the email body
	************************************************************/
		-- SETUP MAIL  
			DECLARE @subject nvarchar(max)  
			SET @subject = @SupplierNumber + ' ' + @subject_Prefix + @OOsRFQCode + ' ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm')    

		-- SEND MAIL 
			EXEC msdb.dbo.sp_send_dbmail 
				@profile_name = 'DBMail',--@email_profile_name,
				@recipients= @EmailAddress, --',--@EmailAddress,
		--		@from_address = @From_email_address, --'CSD Info <csd.info@csd.gov.za >',
				--TODO : remove the following line, only here for testing purposes
			--	@copy_recipients = 'Valieta.Barnard@treasury.gov.za;Joseph.Moloto@treasury.gov.za;adolf.mapadimeng@treasury.gov.za',
			--	@blind_copy_recipients = 'Valieta.Barnard@treasury.gov.za;Joseph.Moloto@treasury.gov.za;adolf.mapadimeng@treasury.gov.za',
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML' ;


		IF @UserID IS NOT NULL
		BEGIN
			exec AddUpdateUserInbox 
				 @UserInboxID = null
				,@UserID = @UserID
				,@CommunicationTypeID = @CommunicationTypeID
				,@Email = @EmailAddress
				,@CellphoneNumber = ''
				,@Body = @body
				,@IsRead = 0
				,@CreatedUserID = 0
				,@CreatedDate = @CreatedDate
				,@Subject = @subject
				,@UserInboxIDOut = @UserInboxIDOut
		 END
	
  END -- while(@index2 <= @max2)
  drop table #Email 
end --while

	drop table #rfqs;
  



  	/****************************************************************************
	**************       UPDATE RFQ 
	*****************************************************************************/  

	IF OBJECT_ID(N'tempdb..#rfqList') IS NOT NULL
		BEGIN
			DROP TABLE #rfqList
		END
	 


	select  
		ROW_NUMBER() over(order by s.RFQID) as rowNumber,
	   s.[RFQID] 
      ,s.[StartDate]
      ,s.[ClosingDate]
      ,s.[CreatedDate] 
      ,s.[EditDate] 
      ,s.[MDRFQStatusID] 
	  ,s.MDRFQAuthoriserStatusID
	  ,s.ValidityDate
	into #rfqList 
	from [RFQ] s  
	where s.[MDRFQStatusID] <> @ClosedStatus
	order by s.RFQID
 

	declare @x int =0 
	declare @rfqCount int

	set @rfqCount = (select max(rowNumber) from #rfqList)
 
	while(@x < @rfqCount)
		begin

			set @x = @x + 1
  
			DECLARE @RFQUpdated bit = 0
			 
			select 
				@rowNumber = rowNumber
				,@StartDate = StartDate
				,@ClosingDate  = ClosingDate
				,@EditDate  = EditDate
				,@MDRFQStatusID  = isnull(MDRFQStatusID,@OpenStatus)
				,@MDRFQAuthoriserStatusID = MDRFQAuthoriserStatusID
				,@RFQID  = RFQID 
				,@ValidityDate = ValidityDate
			from #rfqList
			where @x = rowNumber
	 
				if @MDRFQStatusID = @AuthorisedStatus 
				begin
				 
					if GETDATE() >= @StartDate   /* set status to opened*/ 
					begin   
						update [RFQ] set MDRFQStatusID = @OpenStatus , EditUserID = @BatchUserID, EditDate = GETDATE()
						where RFQID= @RFQID
						set @RFQUpdated = 1	 
					end
				end

				if @MDRFQStatusID = @AwardedStatus 
				   AND @MDRFQAuthoriserStatusID IS NULL
				begin
				 
					if GETDATE() >= @ValidityDate 
					begin   
						update [RFQ] set MDRFQAuthoriserStatusID = (select top 1 MDRFQAuthoriserStatusID from MDRFQAuthoriserStatus where EventCode = 'Award_Not_Authorised') , EditUserID = @BatchUserID, EditDate = GETDATE(),
						AuthorisedBy = @BatchUserID,
						AuthorisedDate = @EditDate,
						MDRFQStatusID = 6,
						MDRFQCancellationReasonID = 5
						where RFQID= @RFQID
						set @RFQUpdated = 1
						
						-- SEND EMAIL
					end
				end
				
				if @MDRFQStatusID = @NotWardedStatus
				   AND @MDRFQAuthoriserStatusID IS NULL				
				begin
				 
					if GETDATE() >= @ValidityDate 
					begin   
						update [RFQ] set MDRFQAuthoriserStatusID = (select top 1 MDRFQAuthoriserStatusID from MDRFQAuthoriserStatus where EventCode = 'Not_Awarded_Not_Authorised') , EditUserID = @BatchUserID, EditDate = GETDATE(),
						AuthorisedBy = @BatchUserID,
						AuthorisedDate = @EditDate,
						MDRFQCancellationReasonID = 5
						where RFQID= @RFQID
						set @RFQUpdated = 1	 
					end
				end

				if @MDRFQStatusID = @CancelledStatus
				   AND @MDRFQAuthoriserStatusID IS NULL				
				begin
				 
					if GETDATE() >= @ValidityDate 
					begin   
						update [RFQ] set MDRFQAuthoriserStatusID = (select top 1 MDRFQAuthoriserStatusID from MDRFQAuthoriserStatus where EventCode = 'Cancellation_Not_Authorised') , EditUserID = @BatchUserID, EditDate = GETDATE(),
						AuthorisedBy = @BatchUserID,
						AuthorisedDate = @EditDate
						where RFQID= @RFQID
						set @RFQUpdated = 1	 
					end
				end

				if @MDRFQStatusID = @CancelledStatus
				   AND GETDATE() >= @ClosingDate
				   AND @MDRFQAuthoriserStatusID IS NULL
				begin  
						update [RFQ] 
						set 
							EditUserID = @BatchUserID,
							EditDate = GETDATE(),
							MDRFQStatusID = 4
						where RFQID= @RFQID
						
					--INSERT Log entry for audit purposes  
					INSERT INTO [dbo].[RFQLog] 
					( 
						RFQID,
						[OOSPublisherID],
						[OOsRFQCode],
						[CSDRFQCode],
						[Title],
						[RFQDistributorUserID],
						[GeneralInformation],
						[StartDate],
						[ClosingDate],
						[CreatedUserID],
						[CreatedDate],
						[EditUserID],
						[EditDate],
						[Deleted],
						[EnquiryEmail],
						[MDRFQStatusID],
						[MDRFQCancellationReasonID],
						[InvitedSupplierCount],
						[RFQFilesCount],
						[ValidityDate],
						[MDRFQAuthoriserStatusID],
						[AuthorisedBy],
						[AuthorisedDate]
					)
					SELECT  
						RFQID,
						[OOSPublisherID],
						[OOsRFQCode],
						[CSDRFQCode],
						[Title],
						[RFQDistributorUserID],
						[GeneralInformation],
						[StartDate],
						[ClosingDate],
						[CreatedUserID],
						[CreatedDate],
						[EditUserID],
						[EditDate],
						[Deleted],
						[EnquiryEmail],
						[MDRFQStatusID],
						[MDRFQCancellationReasonID],
						(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID AND (lr.UnInvited = 0 or lr.UnInvited IS NULL)),
						(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0),
						[ValidityDate],
						[MDRFQAuthoriserStatusID],
						@BatchUserID,
						GETDATE()
					FROM [dbo].[RFQ] where RFQID = @RFQID

					--INSERT Log entry to LinkSupplierRFQLog for audit purposes  
					INSERT INTO [dbo].[LinkSupplierRFQLog] 
					( 
	                   [LinkSupplierRFQID],
	                   [RFQID],  
	                   MasterSupplierIdentificationID,
                   	   MDSupplierRFQStatusID,

	                   CreatedUserID,
	                   CreatedDate,
	                   EditUserID,
	                   EditDate,
	                   Deleted,
	 
	                   [SearchUserID],
	                   [RowNumber],
	                   [SearchDateTime], 
	                   [SupplierNumber],
	                   [LegalName],
	                   [TradingName],
	                   [Name],
	                   [Surname],
	                   [EmailAddress],
	                   [CellphoneNumber],
					   [RFQAwarded],
	                   [Awarded],
	                   [PriceQuoted],
					   [ResponseReceived],
					   [ReasonForNoResponseID]
					)
					SELECT
	                   LSR.[LinkSupplierRFQID],
	                   LSR.[RFQID],  
	                   MasterSupplierIdentificationID,
  	                   MDSupplierRFQStatusID,

	                   LSR.CreatedUserID,
	                   LSR.CreatedDate,
	                   LSR.EditUserID,
	                   GETDATE(),
	                   LSR.Deleted,
	 
	                   [SearchUserID],
	                   [RowNumber],
	                   [SearchDateTime], 
	                   LSR.[SupplierNumber],
	                   [LegalName],
	                   [TradingName],
	                   [Name],
	                   [Surname],
	                   [EmailAddress],
	                   [CellphoneNumber],
					   0,
	                   0,
	                   (select ISNULL(Sum(a.ItemDetailUnitPrice * b.Quantity),0) from LinkRFQSupplierItemDetail a inner join LinkRFQItemDetail b on a.LinkRFQItemDetailId = b.LinkRFQItemDetailId where a.SupplierNumber = LSR.SupplierNumber and a.RFQID = r.RFQID and b.CSDRFQCode = r.CSDRFQCode),
					   LSR.ResponseReceived,
					   [ReasonForNoResponseID]
					FROM [dbo].[LinkSupplierRFQ] LSR
					inner join RFQ r on r.RFQID = LSR.RFQID
					where r.RFQID = @RFQID
					and lsr.MDRFQItemDetailQuotationStatusID = 2

						-------------
					IF NOT EXISTS(Select RFQID from LinkSupplierRFQ where RFQID = @RFQID and MDRFQItemDetailQuotationStatusID = 2)
					BEGIN
						UPDATE RFQ
							SET MDRFQStatusID = 6,
								MDRFQAuthoriserStatusID = 5,
								MDRFQCancellationReasonID = 3,
								AuthorisedBy = @BatchUserID,
								AuthorisedDate = DATEADD(ss, 1,  GETDATE()),
								EditDate = DATEADD(ss, 1,  GETDATE()),
								EditUserID = @BatchUserID
							where RFQID = @RFQID 

						--INSERT Log entry for audit purposes  
						INSERT INTO [dbo].[RFQLog] 
						( 
							RFQID,
							[OOSPublisherID],
							[OOsRFQCode],
							[CSDRFQCode],
							[Title],
							[RFQDistributorUserID],
							[GeneralInformation],
							[StartDate],
							[ClosingDate],
							[CreatedUserID],
							[CreatedDate],
							[EditUserID],
							[EditDate],
							[Deleted],
							[EnquiryEmail],
							[MDRFQStatusID],
							[MDRFQCancellationReasonID],
							[InvitedSupplierCount],
							[RFQFilesCount],
							[ValidityDate],
							[MDRFQAuthoriserStatusID],
							[AuthorisedBy],
							[AuthorisedDate]
						)
						SELECT  
							RFQID,
							[OOSPublisherID],
							[OOsRFQCode],
							[CSDRFQCode],
							[Title],
							[RFQDistributorUserID],
							[GeneralInformation],
							[StartDate],
							[ClosingDate],
							[CreatedUserID],
							[CreatedDate],
							[EditUserID],
							[EditDate],
							[Deleted],
							[EnquiryEmail],
							[MDRFQStatusID],
							[MDRFQCancellationReasonID],
							(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID AND (lr.UnInvited = 0 or lr.UnInvited IS NULL)),
							(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0),
							[ValidityDate],
							[MDRFQAuthoriserStatusID],
							@BatchUserID,
							GETDATE()
						FROM [dbo].[RFQ] where RFQID = @RFQID
							-------------
					END
				end


				if(@MDRFQStatusID = @OpenStatus)
				begin
					 
					if GETDATE() >= @ClosingDate /* set status to closed*/ 
					begin 
						update [RFQ] set MDRFQStatusID = @ClosedStatus, EditUserID = @BatchUserID, EditDate = GETDATE() 
						where RFQID= @RFQID 
						--INSERT Log entry for audit purposes  
						INSERT INTO [dbo].[RFQLog] 
						( 
							RFQID,
							[OOSPublisherID],
							[OOsRFQCode],
							[CSDRFQCode],
							[Title],
							[RFQDistributorUserID],
							[GeneralInformation],
							[StartDate],
							[ClosingDate],
							[CreatedUserID],
							[CreatedDate],
							[EditUserID],
							[EditDate],
							[Deleted],
							[EnquiryEmail],
							[MDRFQStatusID],
							[MDRFQCancellationReasonID],
							[InvitedSupplierCount],
							[RFQFilesCount],
							[ValidityDate],
							[MDRFQAuthoriserStatusID],
							[AuthorisedBy],
							[AuthorisedDate]
						)
						SELECT  
							RFQID,
							[OOSPublisherID],
							[OOsRFQCode],
							[CSDRFQCode],
							[Title],
							[RFQDistributorUserID],
							[GeneralInformation],
							[StartDate],
							[ClosingDate],
							[CreatedUserID],
							[CreatedDate],
							[EditUserID],
							[EditDate],
							[Deleted],
							[EnquiryEmail],
							[MDRFQStatusID],
							[MDRFQCancellationReasonID],
							(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID AND (lr.UnInvited = 0 or lr.UnInvited IS NULL)),
							(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0),
							[ValidityDate],
							[MDRFQAuthoriserStatusID],
							@BatchUserID,
							GETDATE()
						FROM [dbo].[RFQ] where RFQID = @RFQID

					--INSERT Log entry to LinkSupplierRFQLog for audit purposes  
					INSERT INTO [dbo].[LinkSupplierRFQLog] 
					( 
	                   [LinkSupplierRFQID],
	                   [RFQID],  
	                   MasterSupplierIdentificationID,
                   	   MDSupplierRFQStatusID,

	                   CreatedUserID,
	                   CreatedDate,
	                   EditUserID,
	                   EditDate,
	                   Deleted,
	 
	                   [SearchUserID],
	                   [RowNumber],
	                   [SearchDateTime], 
	                   [SupplierNumber],
	                   [LegalName],
	                   [TradingName],
	                   [Name],
	                   [Surname],
	                   [EmailAddress],
	                   [CellphoneNumber],
					   [RFQAwarded],
	                   [Awarded],
	                   [PriceQuoted],
					   [ResponseReceived],
					   [ReasonForNoResponseID]
					)
					SELECT
	                   LSR.[LinkSupplierRFQID],
	                   LSR.[RFQID],  
	                   MasterSupplierIdentificationID,
  	                   MDSupplierRFQStatusID,

	                   LSR.CreatedUserID,
	                   LSR.CreatedDate,
	                   LSR.EditUserID,
	                   GETDATE(),
	                   LSR.Deleted,
	 
	                   [SearchUserID],
	                   [RowNumber],
	                   [SearchDateTime], 
	                   LSR.[SupplierNumber],
	                   [LegalName],
	                   [TradingName],
	                   [Name],
	                   [Surname],
	                   [EmailAddress],
	                   [CellphoneNumber],
					   0,
	                   0,
	                   (select ISNULL(Sum(a.ItemDetailUnitPrice * b.Quantity),0) from LinkRFQSupplierItemDetail a inner join LinkRFQItemDetail b on a.LinkRFQItemDetailId = b.LinkRFQItemDetailId where a.SupplierNumber = LSR.SupplierNumber and a.RFQID = r.RFQID and b.CSDRFQCode = r.CSDRFQCode),
					   LSR.ResponseReceived,
					   [ReasonForNoResponseID]
					FROM [dbo].[LinkSupplierRFQ] LSR
					inner join RFQ r on r.RFQID = LSR.RFQID
					where r.RFQID = @RFQID
					and lsr.MDRFQItemDetailQuotationStatusID = 2

					end 

					if GETDATE() >= @ClosingDate /* set status to closed*/ 
					begin 
						IF NOT EXISTS(Select RFQID from LinkSupplierRFQ where RFQID = @RFQID and MDRFQItemDetailQuotationStatusID = 2)
						BEGIN
							UPDATE RFQ
							SET MDRFQStatusID = 6,
								MDRFQAuthoriserStatusID = 5,
								MDRFQCancellationReasonID = 3,
								AuthorisedBy = @BatchUserID,
								AuthorisedDate = DATEADD(ss, 1,  GETDATE()),
								EditDate = DATEADD(ss, 1,  GETDATE()),
								EditUserID = @BatchUserID
							where RFQID = @RFQID 
							--INSERT Log entry for audit purposes  
							INSERT INTO [dbo].[RFQLog] 
							( 
								RFQID,
								[OOSPublisherID],
								[OOsRFQCode],
								[CSDRFQCode],
								[Title],
								[RFQDistributorUserID],
								[GeneralInformation],
								[StartDate],
								[ClosingDate],
								[CreatedUserID],
								[CreatedDate],
								[EditUserID],
								[EditDate],
								[Deleted],
								[EnquiryEmail],
								[MDRFQStatusID],
								[MDRFQCancellationReasonID],
								[InvitedSupplierCount],
								[RFQFilesCount],
								[ValidityDate],
								[MDRFQAuthoriserStatusID],
								[AuthorisedBy],
								[AuthorisedDate]
							)
							SELECT  
								RFQID,
								[OOSPublisherID],
								[OOsRFQCode],
								[CSDRFQCode],
								[Title],
								[RFQDistributorUserID],
								[GeneralInformation],
								[StartDate],
								[ClosingDate],
								[CreatedUserID],
								[CreatedDate],
								[EditUserID],
								[EditDate],
								[Deleted],
								[EnquiryEmail],
								[MDRFQStatusID],
								[MDRFQCancellationReasonID],
								(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID AND (lr.UnInvited = 0 or lr.UnInvited IS NULL)),
								(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0),
								[ValidityDate],
								[MDRFQAuthoriserStatusID],
								@BatchUserID,
								GETDATE()
							FROM [dbo].[RFQ] where RFQID = @RFQID
						END
					end


					--if the RFQ was updated then flag to update audit. It could be that the RFQ was updated, files or additional suppliers
					set @diff = (DATEDIFF(HOUR,GETDATE(),@EditDate ) ) 
					if @diff >=0 and @diff <=1
					begin 
						set @RFQUpdated = 1	
					end
				end
				 

				IF @RFQUpdated = 1 
				BEGIN 
				--INSERT Log entry for audit purposes  
					INSERT INTO [dbo].[RFQLog] 
					( 
						RFQID,
						[OOSPublisherID],
						[OOsRFQCode],
						[CSDRFQCode],
						[Title],
						[RFQDistributorUserID],
						[GeneralInformation],
						[StartDate],
						[ClosingDate],
						[CreatedUserID],
						[CreatedDate],
						[EditUserID],
						[EditDate],
						[Deleted],
						[EnquiryEmail],
						[MDRFQStatusID],
						[MDRFQCancellationReasonID],
						[InvitedSupplierCount],
						[RFQFilesCount],
						[ValidityDate],
						[MDRFQAuthoriserStatusID],
						[AuthorisedBy],
						[AuthorisedDate]
					)
					SELECT  
						RFQID,
						[OOSPublisherID],
						[OOsRFQCode],
						[CSDRFQCode],
						[Title],
						[RFQDistributorUserID],
						[GeneralInformation],
						[StartDate],
						[ClosingDate],
						[CreatedUserID],
						[CreatedDate],
						[EditUserID],
						[EditDate],
						[Deleted],
						[EnquiryEmail],
						[MDRFQStatusID],
						[MDRFQCancellationReasonID],
						(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID AND (lr.UnInvited = 0 or lr.UnInvited IS NULL)),
						(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0),
						[ValidityDate],
						[MDRFQAuthoriserStatusID],
						@BatchUserID,
						GETDATE()
					FROM [dbo].[RFQ] where RFQID = @RFQID
				END 
		   
		end --while

	drop table #rfqList



 
END
GO
