USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RFQ_Job_Authoriser_Notification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Abram Mmako
-- Create date: 26-04-2023
-- Description:	
-- =================================================================================================== 
CREATE   PROCEDURE [dbo].[RFQ_Job_Authoriser_Notification]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
 BEGIN
	SET NOCOUNT ON;

	begin transaction
	 /**********************************************************************************
	***  Select the suppliers and contacts details to notify about certificate expiry
	***********************************************************************************/ 
	Declare @OpenStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Open')
 	Declare @CreatedStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Created')
 	Declare @AuthorisedStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[EventCode] = 'Status_Authorised')
	Declare @CancelledStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Cancelled')
	Declare @ClosedStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Closed')
	Declare @AwardedStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Awarded')
	Declare @NotWardedStatus int = (select MDRFQStatusID from MDRFQStatus where EventCode = 'Status_NotAwarded')
	DECLARE @ImageHtmlTag NVARCHAR(128) = '<img src="https://uat.csd.gov.za/Images/EmailBanner.jpg" width="900" />';
	DECLARE @ServerName NVARCHAR(128);
	Declare @SendToInbox bit = 0

	Declare @BatchUserID int = (Select top 1 c.UserID from ContactDetails c where c.Email = 'csd.rfqbatch@treasury.gov.za') 
	
	
   SET @ServerName = LOWER(@@SERVERNAME);

	-- Check if the database and server names match the expected values and assign the appropriate tag
	IF @ServerName = LOWER('DEVCSDSQLV1\SQL2012')
	BEGIN
		SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerDev.jpg" width="900" />';
	END
	ELSE IF @ServerName = LOWER('UATCsdSqlV2\SQL2012')
	BEGIN
		SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerUAT.jpg" width="900" />';
	END
	ELSE IF @ServerName = LOWER('TestCsdSqlV1\SQL2012')
	BEGIN
		SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerTest.jpg" width="900" />';
	END

	PRINT 'Server ' + @ServerName

	print @OpenStatus
	print @CreatedStatus
	print @CancelledStatus
	print @ClosedStatus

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
	  s.MDRFQAuthoriserStatusID
	  into #rfqs
		from [RFQ] s 
		INNER JOIN [LinkSupplierRFQ] d on d.RFQID = s.RFQID 
		inner join [MDGovernmentType] md on s.OOSPublisherID= md.GovernmentTypeID
		where [MDRFQStatusID] <> @ClosedStatus
		--AND (d.UnInvited = 0 or d.UnInvited IS NULL)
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
				@ResponseReceived = ResponseReceived
			from #rfqs
			where @index = rowNumber
		
			
	/*********************************************************************************************
	**************        Prepare the email 
	**********************************************************************************************/ 

    IF OBJECT_ID('tempdb..#Email') IS NOT NULL DROP TABLE #Email
	CREATE TABLE #Email
	(  ID INT IDENTITY(1, 1) primary key ,
		EmailAddress varchar(500),
		[Name] varchar(100),
		Surname varchar(100),
		OosName varchar(100),
		UserID int
	)

	INSERT INTO #Email(EmailAddress,[Name],Surname,OosName,UserID)
	Exec [GetRFQAuthoriserBidOfficeContact] @RFQID

	select * from #Email

  declare @index2 int =0, @max2 int
  set @max2 = (select max(ID) from #Email)

while(@index2 < @max2)
BEGIN
			set @index2 = @index2 + 1

			select @EmailAddress= EmailAddress,
			@FirstName = [Name],
			@LastName = Surname,
			@UserID = UserID
			--@MasterContactID = MasterContactID
			from #Email
			where ID = @index2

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

         IF (@MDRFQStatusID = @CreatedStatus and @StartDate > GETDATE())
			BEGIN

										/*********************************************************************************************
					**************        Prepare the email 
					**********************************************************************************************/ 
			 SET @body = '<table width="900" style="font-family:Verdana; font-size:10pt;" align="left">
		<tr>
			<td>
				<div style="border-width:2px; border-color:gray; border-style:solid;">
					<div style="margin:15px">
						<br />'

						+@ImageHtmlTag+
						'<br /><br />

						<div>
							Dear '+ @FirstName +' ' + @LastName +'
							<br />
							<p>  
								 A new RFQ has been created and is awaiting your review and authorisation.
							</p>
							<p><strong>RFQ Number:</strong> '+ @OOsRFQCode +'</p>
						    <p><strong>RFQ Title:</strong> '+ @Title +'</p>
							<p><strong>Organ of State:</strong> '+ @OOSName + '</p>
							<p><strong>RFQ Publish Date:</strong> '+ convert(varchar(60),@StartDate) + '</p>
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

	 		declare @CreateAuthoriserSubject varchar(200) = @OOsRFQCode + ' has been created at '+  convert(varchar(60),@StartDate);
			EXEC msdb.dbo.sp_send_dbmail 
			 -- @from_address = 'CSD Team<csd.support@treasury.gov.za>',
			@profile_name = 'DBMail', 
			@recipients= @EmailAddress,
			@subject = @CreateAuthoriserSubject,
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
				,@Subject = @CreateAuthoriserSubject
				,@UserInboxIDOut = @UserInboxIDOut
		 END
	END
  END -- while(@index2 <= @max2)
end --while

   drop table #rfqs;
  commit transaction
END
GO
