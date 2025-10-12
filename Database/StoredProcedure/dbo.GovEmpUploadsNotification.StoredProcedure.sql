USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GovEmpUploadsNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	Selects the supplier whose BBBEE certificates are about to expire and send emails 

 --TO send first reminder notification , value mustbe equal to lastDayOfMonth - today
--[dbo].[GovEmpUploadsNotification] 	@first_reminder_day  = 0,	@second_reminder_day  = 1 
 --TO send second reminder notification 
--[dbo].[GovEmpUploadsNotification] 	@first_reminder_day  = 7,	@second_reminder_day  = 0
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[GovEmpUploadsNotification]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@first_reminder_day int = 7,
	@second_reminder_day int = 1 
 AS 
 BEGIN
	SET NOCOUNT ON;

	 /**********************************************************************************
	***  Select the suppliers and contacts details to notify about certificate expiry
	***********************************************************************************/ 

	IF ( 
	  DATEDIFF(DAY,GETDATE(),EOMONTH(GETDATE()) )   = @first_reminder_day  
	 	or DATEDIFF(DAY,GETDATE(),EOMONTH(GETDATE()) )   = @second_reminder_day
	 
	   )  
	BEGIN 

	


	select 
	ROW_NUMBER() over(order by Email) as rowNumber,
	c.Name,
	c.Surname,
	c.Email,-- 'adolf.mapadimeng@gijima.com;adolf.mapadimeng@treasury.gov.za' as 'Email' , --c.Email,
	c.UserID,
	s.Name as 'OOSName', 
	(
		select top 1 CreatedDate  
		from [CentralSupplierDBUploads].[dbo].[GovernmentEmployeeFiles] f 
		where f.MDGovernmentTypeID = s.GovernmentTypeID
		order by CreatedDate DESC 
	 ) as LastFileUploadDate

   , 
	(
		select top 1 c.Email  
		from [CentralSupplierDBUploads].[dbo].[GovernmentEmployeeFiles] f 
		INNER JOIN ContactDetails c on c.UserID = f.UserID
		where f.MDGovernmentTypeID = s.GovernmentTypeID
		order by CreatedDate DESC 
	 ) as LastFileUploaderEmail

   ,

	isnull( 
	(
		select top 1 f.GovernmentEmployeeFileID  
		from [CentralSupplierDBUploads].[dbo].[GovernmentEmployeeFiles] f 
		where f.MDGovernmentTypeID = s.GovernmentTypeID
		order by CreatedDate DESC 
	) , '00000000-0000-0000-0000-000000000000') as GovernmentEmployeeFileID
	  into #GovUsers 
	from [user] u 
	inner join ContactDetails c on c.UserID = u.UserID
	inner join LinkUserRole  l on l.UserID  = u.UserID
	inner join UserRole r on r.RoleID = l.RoleID  and r.EventCode = 'ROLE_OOS_GOVEMP_UPLOAD'
	inner join LinkOrganOfStateUser lu on lu.UserID = u.UserID
	inner join MDGovernmentType s on s.GovernmentTypeID = lu.OrganOfStateID
 
  
	delete from #GovUsers where cast ( FORMAT  ( LastFileUploadDate  , 'yyyyMM') as int) >= cast(FORMAT (GETDATE()  , 'yyyyMM') as int)  --delete the ones that were updated this month 
 --update [CentralSupplierDBUploads].[dbo].[GovernmentEmployeeFiles]  set  CreatedDate = '2020-07-16 21:47:38.927' where GovernmentEmployeeFileID = '0D497467-91CF-4E03-9AC0-66B63591F513'
-- select * from #GovUsers 
 --delete from #GovUsers  

	/****************************************************************************
	**************        Now go through the select suppliers and send emails
	*****************************************************************************/  
	declare @index int =0, @max int

	set @max = (select max(rowNumber) from #GovUsers)

	while(@index < @max)
		begin

			set @index = @index + 1
 
			DECLARE @rowNumber int  
			DECLARE @LastFileUploadDate VARCHAR(200)  = null  
			DECLARE @IssuedBy VARCHAR(200) 
			DECLARE @FirstName VARCHAR(200) 
			DECLARE @LastName VARCHAR(200) 
			DECLARE @EmailAddress VARCHAR(200) 
			DECLARE @OOSName VARCHAR(200) 
			DECLARE @UserID int = null 
			DECLARE @LastFileUploaderEmail VARCHAR(200)   = null 
			select 
				@rowNumber = [rowNumber]
				,@LastFileUploadDate =  LastFileUploadDate       
				,@FirstName = Name
				,@LastName = Surname
				,@EmailAddress  = Email
				,@OOSName = OOSName
				,@UserID = [UserID]
				,@LastFileUploaderEmail = LastFileUploaderEmail
			from #GovUsers 
			where @index = rowNumber
		
		if @index = @rowNumber 
		begin 
		  
			declare @body varchar(max) = '';
			declare @bodyLine varchar(500) = 
							 CASE 
								WHEN @LastFileUploadDate IS NULL  THEN 'There is no record that this Organ of State have successfully uploaded a file.'
								ELSE 'Last successful file was uploaded on ' +  FORMAT  ( CAST(@LastFileUploadDate AS datetime)   , 'dd-MM-yyyy HH:mm')  + ' by ' + @LastFileUploaderEmail    
							  END ; 
   
	/*********************************************************************************************
	**************        Prepare the email 
	**********************************************************************************************/ 
		 SET @body = '<table width="900" style="font-family:Verdana; font-size:10pt;" align="left">
		<tr>
			<td>
				<div style="border-width:2px; border-color:gray; border-style:solid;">
					<div style="margin:15px">
						<br />

						<img src="https://secure.csd.gov.za/Images/EmailBanner.jpg" width="900" />
						<br /><br />

						<div>
							Dear '+ @FirstName +' ' + @LastName +'
							<br />
							<br />
							<p>  
								Please remember to upload your government employee file. 
							 
							 <br />
						  
						        '+ @bodyLine +'
								 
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
	<br />
	 ' 
	/***********************************************************
	**************        END preparing the email body
	************************************************************/
		-- SETUP MAIL  
			DECLARE @subject nvarchar(max)  
			SET @subject = 'GovEmp Uploads for ' + @OOSName + ' '+
				(case WHEN DATEDIFF(DAY,GETDATE(),EOMONTH(GETDATE()) )   = @first_reminder_day
					 THEN 'First'
					 ELSE 'Final'
				 END
				)
			 + ' Reminder ' + FORMAT  ( GETDATE()  , 'MMM-yyyy') 




SET @EmailAddress =   
CASE lower(@@servername)
	WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za'
	WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za'
	WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
	WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
	WHEN 'prodcsdsqlv1\sql2012'	THEN @EmailAddress
	WHEN 'prodcsdsqlv2\sql2012'	THEN @EmailAddress
END

		-- SEND MAIL 
			EXEC msdb.dbo.sp_send_dbmail 
				@profile_name = @email_profile_name,
				@recipients= @EmailAddress, 
				--TODO : remove the following line, only here for testing purposes
			 --	@copy_recipients = 'adolf.mapadimeng@treasury.gov.za',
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
				,@Email = @EmailAddress
				,@CellphoneNumber = ''
				,@Body = @body
				,@IsRead = 0
				,@CreatedUserID = 0
				,@CreatedDate = @CreatedDate
				,@Subject = @subject
				,@UserInboxIDOut = @UserInboxIDOut
		 END
		 
		 end 

		end

	drop table #GovUsers
  
  END 
END
GO
