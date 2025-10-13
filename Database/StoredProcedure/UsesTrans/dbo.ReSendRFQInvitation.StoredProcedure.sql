USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ReSendRFQInvitation]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 15-04-2024
-- Description:	Takes RFQID and resend all the suppliers that were previously invited
-- =================================================================================================== 
-- EXEC [dbo].[ReSendRFQInvitation] 4573, 311
CREATE     PROCEDURE [dbo].[ReSendRFQInvitation]   @RFQID int,@ReSendRFQInvitationCreatedByUserID int,@email_profile_name varchar(100) ='CSD Development Mail', @From_email_address varchar(100) ='CSD Info <csd.info@csd.gov.za >'
AS BEGIN
    SET NOCOUNT ON;
    begin transaction
    /**********************************************************************************
	***  Select the suppliers and contacts details to notify about certificate expiry
	***********************************************************************************/
    Declare @OpenStatus       int=(select top 1 t.[MDRFQStatusID]  from [MDRFQStatus] t where t.[Name]='Open')
    Declare @CreatedStatus    int=(select top 1 t.[MDRFQStatusID]  from [MDRFQStatus] t where t.[Name]='Created')
    Declare @AuthorisedStatus int=(select top 1 t.[MDRFQStatusID]  from [MDRFQStatus] t  where t.[EventCode]='Status_Authorised')
    Declare @CancelledStatus  int=(select top 1 t.[MDRFQStatusID]  from [MDRFQStatus] t  where t.[Name]='Cancelled')
    Declare @ClosedStatus     int=(select top 1 t.[MDRFQStatusID]  from [MDRFQStatus] t  where t.[Name]='Closed')
    Declare @AwardedStatus    int=(select top 1 t.[MDRFQStatusID]  from [MDRFQStatus] t  where t.[Name]='Awarded')
    Declare @NotWardedStatus  int=(select top 1    MDRFQStatusID   from  MDRFQStatus     where EventCode='Status_NotAwarded')
    Declare @SendToInbox bit=0
    Declare @BatchUserID int=(Select top 1 c.UserID from ContactDetails c where c.Email='csd.rfqbatch@treasury.gov.za')
    DECLARE @SentEmailCounter int = 0
	DECLARE @ImageHtmlTag NVARCHAR(128) = '<img src="https://uat.csd.gov.za/Images/EmailBanner.jpg" width="900" />';
	DECLARE @ServerName NVARCHAR(128);
    print @OpenStatus
    print @CreatedStatus
    print @CancelledStatus
    print @ClosedStatus
 
    /****************************************************************************
	**************        Select list of RFQ and suppliers that needs to be invited INTO Temp table #rfqs
	*****************************************************************************/
    DECLARE @CommunicationTypeID int=(Select top 1 t.CommunicationTypeID  from MDCommunicationType t  where t.Code='01')
    DECLARE @CreatedDate DateTime=GETDate()
    DECLARE @UserInboxIDOut uniqueidentifier=null
    select ROW_NUMBER() over (order by s.RFQID) as rowNumber, s.[RFQID], [OOSPublisherID], [OOsRFQCode], [CSDRFQCode], [Title], [RFQDistributorUserID], [GeneralInformation], [StartDate], [ClosingDate], s.[CreatedDate], s.[EditUserID], s.[EditDate], s.[Deleted], (select top 1 UserID from ContactDetails where Email=d.EmailAddress) as [CreatedUserID], [EnquiryEmail], [MDRFQStatusID],
        
        d.EmailAddress, d.Surname, d.SupplierNumber, d.[Name], d.[LegalName], md.[Name] as OOSName, d.DateEmailSentOnOpen, d.DateEmailSentOnClose, d.DateEmailSentOnCancel, d.[LinkSupplierRFQID], s.[ValidityDate], d.[Awarded], d.[DateEmailSentOnAwarded], d.[DateEmailSentOnNotAwarded], d.[ResponseReceived], s.MDRFQAuthoriserStatusID, s.IsThereBriefingSession
    into #rfqs
    from [RFQ] s
         INNER JOIN [LinkSupplierRFQ] d on d.RFQID=s.RFQID
         inner join [MDGovernmentType] md on s.OOSPublisherID=md.GovernmentTypeID
    where s.RFQID = @RFQID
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

    /****************************************************************************
	**************        Now go through the select suppliers and send emails
	*****************************************************************************/
    declare @index int=0, @max int
    set @max=(select max(rowNumber)from #rfqs)
    print @max 
    while(@index<@max)begin

        print 'LOOP : '
        print  @index
        set @index=@index+1
        DECLARE @rowNumber int
        DECLARE @StartDate datetime
        DECLARE @ClosingDate datetime
        DECLARE @EditDate datetime
        DECLARE @MDRFQStatusID int
        DECLARE @MDRFQAuthoriserStatusID int
      --  DECLARE @RFQID int
        DECLARE @IssuedBy VARCHAR(200)
        DECLARE @FirstName VARCHAR(200)
        DECLARE @LastName VARCHAR(200)
        DECLARE @EmailAddress VARCHAR(200)
        DECLARE @UserID int=null
        DECLARE @RemainingDaysBeforeExpiry VARCHAR(200) =null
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
        declare @SubmittedQuotationCount int=0
        declare @IsThereBriefingSessionStr varchar(10)

        select @rowNumber=rowNumber, @StartDate=StartDate, @ClosingDate=ClosingDate, @EditDate=EditDate, @MDRFQStatusID=isnull(MDRFQStatusID, @OpenStatus), @MDRFQAuthoriserStatusID=MDRFQAuthoriserStatusID, @RFQID=RFQID, @FirstName=[Name], @LastName=Surname, @EmailAddress=EmailAddress, @Title=Title, @SupplierNumber=SupplierNumber, @Userid=CreatedUserID, @LegalName=LegalName, @GeneralInformation=GeneralInformation, @OOsRFQCode=isnull(OOsRFQCode, ''), @CSDRFQCode=CSDRFQCode, @OOSName=OOSName, @DateEmailSentOnOpen=DateEmailSentOnOpen, @DateEmailSentOnClose=DateEmailSentOnClose, @DateEmailSentOnCancel=DateEmailSentOnCancel, @LinkSupplierRFQID=LinkSupplierRFQID, @SupplierNumber=SupplierNumber, @ValidityDate=ValidityDate, @Awarded=Awarded, @DateEmailSentOnAwarded=DateEmailSentOnAwarded, @DateEmailSentOnNotAwarded=DateEmailSentOnNotAwarded, @ResponseReceived=ResponseReceived, @IsThereBriefingSessionStr=(case IsThereBriefingSession when 1 then 'Yes' else 'No' end)
        from #rfqs
        where @index=rowNumber

        select @SubmittedQuotationCount=count(l.SupplierNumber)
        from LinkSupplierRFQ l
             inner join RFQ r on l.RFQID=r.RFQID
        where l.RFQID=@RFQID and l.MDRFQItemDetailQuotationStatusID=2

        /*********************************************************************************************
    	**************        Prepare the email 
    	**********************************************************************************************/
        select ROW_NUMBER() over (order by MC.EmailAddress) as rowNumber, MC.EmailAddress, MC.[Name], MC.Surname, MC.MasterContactID, (select top 1 UserID from ContactDetails where Email=MC.EmailAddress) as UserID
        into #Email
        from LinkMasterContactType lmc
             inner join MasterContact MC on MC.MasterContactID=lmc.MasterContactID
             inner join LinkMasterSupplierContact L on L.MasterContactID=MC.MasterContactID
             inner join MasterSupplierIdentification F on F.MasterSupplierIdentificationID=L.MasterSupplierID
             inner join [dbo].[MDContactType] TP on TP.ContactTypeID=lmc.ContactTypeID
        where TP.EventCode='TYPE_BID_OFFICE' and F.SupplierNumber=@SupplierNumber
        order by MC.EmailAddress

        declare @index2 int=0, @max2 int
        set @max2=(select max(rowNumber)from #Email)
        while(@index2<@max2)BEGIN

            print  @index2
            print 'LOOP2 : '+ @EmailAddress
            set @index2=@index2+1

            select @EmailAddress=EmailAddress, @FirstName=[Name], @LastName=Surname, @UserID=UserID, @MasterContactID=MasterContactID
            from #Email
            where @index2=rowNumber

            declare @body varchar(max) ='';
            declare @message1 varchar(max) ='';
            declare @message varchar(max) ='';
            declare @subject_Prefix varchar(max) ='RFQ Invitation - ';

            Set @message1='<p> You are invited to participate in this RFQ process as a potential supplier - '+@LegalName+'.</p>' -- @Title;
            set @message1=@message1+'<p><strong> RFQ Number:</strong> '+@OOsRFQCode+'<br/></p>'
            set @message1=@message1+'<p><strong> RFQ Title:</strong> '+@Title+'<br/></p>'
            set @message1=@message1+'<p><strong> RFQ Description:</strong><br/> '
            set @message1=@message1+@GeneralInformation+'</p>'
            set @message1=@message1+'        <table style="border-width:1px; border-color:gray; border-style:solid;">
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
                                            <th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">'+@OOSname+'</th>
                                            <th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">'+FORMAT(@StartDate, 'dd-MM-yyyy HH:mm')+'</th>
                                            <th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">'+FORMAT(@ClosingDate, 'dd-MM-yyyy HH:mm')+'</th>
                        					<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">'+FORMAT(@ValidityDate, 'dd-MM-yyyy')+'</th>
                        					<th style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">'+@IsThereBriefingSessionStr+'</th>
                                        </tr>
                                    </tbody>
                                </table>'
            set @message1=@message1+'<p><strong>Please Note: </strong>The RFQ validity date begins after the closing date.</p> '
      
    
 
            SET @body='<table width="900" style="font-family:Verdana; font-size:10pt;">
                		<tr>
                			<td>
                				<div style="border-width:2px; border-color:gray; border-style:solid;">
                					<div style="margin:15px">
                						<br />

                						'+@ImageHtmlTag+'
                						<br /><br />

                						<div>
                							Dear '+@FirstName+' '+@LastName+'
                							<br />
                							<br />
                							<p> 
                								'+@message1+'
                							</p>'
                            IF @message1 LIKE '%'+'You are invited to participate'+'%' BEGIN
                                set @body=@body+'<p>
                							         To view more details about this RFQ, please login to your CSD account.
                							     </p>'
                            END
                            ELSE BEGIN
                                set @body=@body+'<p>
                							         Please log into your CSD account to view the RFQ details.
                							    </p>'
                            END
                            set @body=@body+'</div>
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
            SET @subject=@SupplierNumber+' '+@subject_Prefix+@OOsRFQCode+' '+FORMAT(GETDATE(), 'dd-MM-yyyy HH:mm')

            -- SEND MAIL 
            EXEC msdb.dbo.sp_send_dbmail @profile_name='DBMail', @recipients=@EmailAddress, @subject=@subject, @body=@body, @body_format='HTML';
            IF @UserID IS NOT NULL BEGIN
                exec AddUpdateUserInbox @UserInboxID=null, @UserID=@UserID, @CommunicationTypeID=@CommunicationTypeID, @Email=@EmailAddress, @CellphoneNumber='', @Body=@body, @IsRead=0, @CreatedUserID=0, @CreatedDate=@CreatedDate, @Subject=@subject, @UserInboxIDOut=@UserInboxIDOut
            END
 
            INSERT INTO [dbo].[RFQInvitationResend] ([LinkSupplierRFQID],MasterContactID,[CreatedUserID],[CreatedDate],[EditUserID],[EditDate])
                                             VALUES (@LinkSupplierRFQID,@MasterContactID,@ReSendRFQInvitationCreatedByUserID,GETDATE() ,@ReSendRFQInvitationCreatedByUserID,GETDATE() )
              
            SET @SentEmailCounter = @SentEmailCounter +1;
        END -- while(@index2 <= @max2)
        drop table #Email
 
    end --while
    drop table #rfqs;

    UPDATE RFQ
    SET 
        ResendInvitationCounter= ISNULL(ResendInvitationCounter, 0) + 1 
        ,ResendInvitationFirstDateTime = CASE WHEN ResendInvitationFirstDateTime IS NULL THEN GETDATE() ELSE ResendInvitationFirstDateTime END
        ,ResendInvitationLastDateTime = GETDATE()  
        ,ResendInvitationCreatedFirstByUserID = CASE WHEN ResendInvitationCreatedFirstByUserID IS NULL THEN @ReSendRFQInvitationCreatedByUserID ELSE ResendInvitationCreatedFirstByUserID END 
        ,ResendInvitationCreatedLastByUserID = @ReSendRFQInvitationCreatedByUserID
    where RFQID=@RFQID

    --INSERT Log entry for audit purposes  
    INSERT INTO [dbo].[RFQLog](RFQID, [OOSPublisherID], [OOsRFQCode], [CSDRFQCode], [Title], [RFQDistributorUserID], [GeneralInformation], [StartDate], [ClosingDate], [CreatedUserID], [CreatedDate], [EditUserID], [EditDate], [Deleted], [EnquiryEmail], [MDRFQStatusID], [MDRFQCancellationReasonID], [InvitedSupplierCount], [RFQFilesCount], [ValidityDate], [MDRFQAuthoriserStatusID], [AuthorisedBy], [AuthorisedDate],ResendInvitationCounter,ResendInvitationFirstDateTime,ResendInvitationLastDateTime,ResendInvitationCreatedFirstByUserID,ResendInvitationCreatedLastByUserID)
    SELECT RFQID, [OOSPublisherID], [OOsRFQCode], [CSDRFQCode], [Title], [RFQDistributorUserID], [GeneralInformation], [StartDate], [ClosingDate], [CreatedUserID], [CreatedDate], [EditUserID], [EditDate], [Deleted], [EnquiryEmail], [MDRFQStatusID], [MDRFQCancellationReasonID], (select count(*)
                                                                                                                                                                                                                                                                                       from LinkSupplierRFQ lr
                                                                                                                                                                                                                                                                                       where lr.RFQID=@RFQID AND(lr.UnInvited=0 or lr.UnInvited IS NULL)), (select count(*)from RFQFile f where f.RFQID=@RFQID and f.Deleted=0), [ValidityDate], [MDRFQAuthoriserStatusID], @BatchUserID, GETDATE() ,ResendInvitationCounter,ResendInvitationFirstDateTime,ResendInvitationLastDateTime,ResendInvitationCreatedFirstByUserID,ResendInvitationCreatedLastByUserID
    FROM [dbo].[RFQ]
    where RFQID=@RFQID

    commit transaction

    select @SentEmailCounter AS SentEmailCounter
END
GO
