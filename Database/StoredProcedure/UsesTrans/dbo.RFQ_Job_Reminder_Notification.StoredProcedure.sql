USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RFQ_Job_Reminder_Notification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Nhlamulo Shingange
-- Create date: 08-11-2021
-- Description:	Selects RFQs that have not been awarded and send emails to Organ of state users with escalation role
-- =================================================================================================== 
CREATE   PROCEDURE [dbo].[RFQ_Job_Reminder_Notification]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
 BEGIN
	SET NOCOUNT ON;

	begin transaction

		Declare @ClosedStatus int =  (select top 1  t.[MDRFQStatusID] from [MDRFQStatus] t where t.[Name] = 'Closed')
		DECLARE @ImageHtmlTag NVARCHAR(128) = '<img src="https://uat.csd.gov.za/Images/EmailBanner.jpg" width="900" />';
		DECLARE @ServerName NVARCHAR(128);
		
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

select 
ROW_NUMBER() over(order by r.RFQID) as rowNumber
,r.[RFQID]
,r.[OOSPublisherID]
,r.OOsRFQCode
,r.Title
,r.ValidityDate
,( DATEDIFF(day,r.ClosingDate,GETDATE())) as 'Overdue'
,r.ClosingDate
,md.[Name] as OOSName
,cd.Name
,cd.Surname
,cd.Email
,(select Email from ContactDetails where UserID = r.CreatedUserID ) as 'CreatedBy'
,ur.UserID
into #rfqs
    from RFQ r
    inner join [MDGovernmentType] md on r.OOSPublisherID= md.GovernmentTypeID
    inner join [LinkOrganOfStateUser] ou on ou.OrganOfStateID = md.GovernmentTypeID
    inner join [LinkUserRole] ur on ou.UserID = ur.UserID
    inner join [ContactDetails] cd on ur.UserID = cd.UserID
    where r.AwardDate is null 
    and (select DATEDIFF( day, GETDate(), r.ValidityDate)) <= 7
	and (select DATEDIFF( day, GETDate(), r.ValidityDate)) > 0
    and ur.RoleID = 26
	and r.MDRFQStatusID = 4

	select DISTINCT(Email) into #contacts from #rfqs

SELECT * into #Contact  FROM (
  SELECT
    ROW_NUMBER() OVER (ORDER BY Email ASC) AS RowNumber,
    Email
  FROM #contacts
) AS Email

	declare @index int =0, @maxContacts int

	set @maxContacts = (select count(Email) from #contacts)

	print @maxContacts 

	while(@index < @maxContacts)
		begin

			set @index = @index + 1

	DECLARE @RFQID int 
	DECLARE @OOSPublisherID int
	DECLARE @OOsRFQCode VARCHAR(200) 
	DECLARE @Title VARCHAR(200)
	DECLARE @ClosingDate datetime
	DECLARE @ValidityDate datetime
	DECLARE @Overdue VARCHAR(200)  
	DECLARE @OOSName VARCHAR(200) 
	DECLARE @FirstName varchar(200)
	DECLARE @LastName varchar(200)
	DECLARE @Email VARCHAR(200)
	DECLARE @CreatedBy VARCHAR(200)
	DECLARE @UserID int

			select
			ROW_NUMBER() over(order by RFQID) as Row,
			RFQID,
			OOSPublisherID,
			OOsRFQCode,
			Title,
			ValidityDate,
			Overdue,
			OOSName,
			r.Email,
			Name,
			Surname,
			UserID,
			CreatedBy,
			ClosingDate
			into #userRFQs
            from #rfqs r 
			inner join #Contact c on c.Email = r.Email 
			where c.RowNumber = @index

			declare @count int =0, @maxRFQs int

	        set @maxRFQs = (select max(Row) from #userRFQs)

			declare @body varchar(max) = '';


			declare @message varchar(max)='';
			declare @message1 varchar(max)='';
			declare @message2 varchar(max)='';

			Set @message1 = '<p> This is a reminder that there are <strong>' + CAST(@maxRFQs as varchar(20)) + '</strong>  RFQs that needs to be awarded.</p>'
			set @message1 =@message1 + '<p>Please login to your CSD account to see more details about the RFQ(s).</p>'
			set @message1 =@message1 + '<table>
            <thead  style="background-color: #5cb85c">
                <tr">
                    <th style="padding:3px;text-align:left;width:20%">RFQ Number</th>
					<th style="padding:3px;text-align:left;width:30%">RFQ Title</th>
					<th style="padding:3px;text-align:left;width:20%">Created By</th>
					<th style="padding:3px;text-align:left;width:20%">RFQ Closing Date</th>
					<th style="padding:3px;text-align:left;width:10%">Overdue</th>
                </tr>
<thead>
            <tbody>'	
				while(@count < @maxRFQs)
		          begin

			set @count = @count + 1
			select
			@RFQID = RFQID,
			@OOSPublisherID = OOSPublisherID,
			@OOsRFQCode = OOsRFQCode,
			@Title = Title,
			@ClosingDate = ClosingDate,
			@ValidityDate = ValidityDate,
			@Overdue = Overdue,
			@OOSName = OOSName,
			@FirstName = Name,
			@LastName = Surname,
			@Email = Email,
			@CreatedBy = CreatedBy,
			@UserID = UserID
			from #userRFQs where Row = @count

			set @message1 = @message1 + 
				
                '<tr style="border-width:1px; border-color:gray; border-style:solid;">
				   <th style="padding:3px;font-weight:100;text-align:left">' + @OOsRFQCode + '</th>
					<th style="padding:3px;font-weight:100;text-align:left">' + @Title + '</th>
					<th style="padding:3px;font-weight:100;text-align:left">' + @CreatedBy + '</th>
					<th style="padding:3px;font-weight:100;text-align:left">' + FORMAT ( @ClosingDate , 'dd-MM-yyyy') + '</th>
					<th style="padding:3px;font-weight:100;text-align:left">' + @Overdue + ' Days </th>
				</tr>'



			Set @message2 = '<p> This is a reminder that there is <strong>' + CAST(@maxRFQs as varchar(20)) + '</strong>  RFQ that has exceeded the RFQ validity date and needs to be awarded.</p>'
			set @message2 =@message2 + '<p>Please login to your CSD account to see more details about the RFQ(s).</p>'
			set @message2 =@message2 + '<table>
            <thead  style="background-color: #5cb85c">
                <tr">
                    <th style="padding:3px;text-align:left;width:20%">RFQ Number</th>
					<th style="padding:3px;text-align:left;width:30%">RFQ Title</th>
					<th style="padding:3px;text-align:left;width:20%">Created By</th>
					<th style="padding:3px;text-align:left;width:20%">RFQ Closing Date</th>
					<th style="padding:3px;text-align:left;width:10%">Overdue</th>
                </tr>
<thead>
            <tbody>

			                <tr style="border-width:1px; border-color:gray; border-style:solid;">
				   <th style="padding:3px;font-weight:100;text-align:left">' + @OOsRFQCode + '</th>
					<th style="padding:3px;font-weight:100;text-align:left">' + @Title + '</th>
					<th style="padding:3px;font-weight:100;text-align:left">' + @CreatedBy + '</th>
					<th style="padding:3px;font-weight:100;text-align:left">' + FORMAT ( @ClosingDate , 'dd-MM-yyyy') + '</th>
					<th style="padding:3px;font-weight:100;text-align:left">' + @Overdue + ' Day </th>
				</tr>

				            </tbody>
        </table>'
					end
	   drop table #userRFQs
			set @message1 = @message1 + '

            </tbody>
        </table>'


		if @maxRFQs > 1
		  begin
		    set @message = @message1
		  end

		if @maxRFQs = 1
		   begin
		     set @message = @message2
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
							         To view more details about this RFQ, pleasse login to your CSD account.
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
						<img src="https://secure.csd.gov.za/Images/emailfooter.png" width="900" />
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
			SET @subject = 'RFQ(s) Award Reminder - ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm')    

		-- SEND MAIL 
			EXEC msdb.dbo.sp_send_dbmail 
				@profile_name = @email_profile_name,
				@recipients= @Email, --',--@EmailAddress,
		--		@from_address = @From_email_address, --'CSD Info <csd.info@csd.gov.za >',
				--TODO : remove the following line, only here for testing purposes
			--	@copy_recipients = 'Valieta.Barnard@treasury.gov.za;Joseph.Moloto@treasury.gov.za;adolf.mapadimeng@treasury.gov.za',
			--	@blind_copy_recipients = 'Valieta.Barnard@treasury.gov.za;Joseph.Moloto@treasury.gov.za;adolf.mapadimeng@treasury.gov.za',
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML' ;
 	/****************************************************************************
	**************        Now Add to user inbox
	*****************************************************************************/ 
    DECLARE @CommunicationTypeID int  = (Select top 1 t.CommunicationTypeID from MDCommunicationType  t where t.Code = '01')
	DECLARE @CreatedDate DateTime  = GETDate()
	DECLARE @UserInboxIDOut uniqueidentifier  = null

		IF @UserID IS NOT NULL
		BEGIN
			exec AddUpdateUserInbox 
				 @UserInboxID = null
				,@UserID = @UserID
				,@CommunicationTypeID = @CommunicationTypeID
				,@Email = @Email
				,@CellphoneNumber = ''
				,@Body = @body
				,@IsRead = 0
				,@CreatedUserID = 0
				,@CreatedDate = @CreatedDate
				,@Subject = @subject
				,@UserInboxIDOut = @UserInboxIDOut
		 END


       end
	   drop table #Contact
	   drop table #contacts
	   drop table #rfqs

  commit transaction
END
GO
