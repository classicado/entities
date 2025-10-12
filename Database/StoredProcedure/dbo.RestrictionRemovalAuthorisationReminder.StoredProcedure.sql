USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RestrictionRemovalAuthorisationReminder]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RestrictionRemovalAuthorisationReminder]
	@email_profile_name varchar (100) = 'DBMail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
 BEGIN
	SET NOCOUNT ON;

-- Supplier
select 
		ROW_NUMBER() over(order by sr.SupplierNumber) as rowNumber,
		sr.SupplierNumber, 
		sr.LegalName,
		gt.[Name] as RestrictionOos
into #SupRestriction
from SupplierRestriction sr
INNER JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = sr.MDGovermentTypeID
where srs.EventCode = 'REMOVAL_AWAITING'
and
   		DATEDIFF(d,case
			when sr.EditDate IS NULL Then sr.DateRemoval
			ELSE sr.EditDate
		END, GETDATE()) > 4

-- Authoriza
select 
	ROW_NUMBER() over(order by mc.Email) as rowNumber,
	mc.Name, 
	mc.Surname, 
	mc.Email,
	mc.UserID
	into #Authoriza
from UserRole u
inner join LinkUserRole l on u.RoleID = l.RoleID
inner join ContactDetails mc on l.UserID = mc.UserID
where u.EventCode = 'RESTRICTION_AUTHORISER'


	declare @index int =0, @max int
	set @max = (select max(rowNumber) from #SupRestriction)

	while(@index < @max)
		BEGIN
			set @index = @index + 1
			DECLARE @rowNumber int 
			DECLARE @LegalName VARCHAR(200)  = null  
			DECLARE @SupplierNumber VARCHAR(200)
			DECLARE @RestrictionOos VARCHAR(300)  = null 

		    declare @AuthIndex int =0, @AuthMax int
			set @AuthMax = (select max(rowNumber) from #Authoriza)

			select 
				@rowNumber = [rowNumber]
				,@LegalName =  LegalName       
				,@SupplierNumber = SupplierNumber
				,@RestrictionOos = RestrictionOos 
			from #SupRestriction 
			where @index = rowNumber

			DECLARE @subject nvarchar(max)
			SET @subject = 'Removal of Supplier Authorisation Reminder: ' + @SupplierNumber +' '+ FORMAT(GETDATE() , 'dd-MM-yyyy HH:mm') 


		While(@AuthIndex < @AuthMax)
		BEGIN
			set @AuthIndex = @AuthIndex + 1
			
			DECLARE @AuthRowNumber int
			DECLARE @AuthName VARCHAR(200)
			DECLARE @AuthEmailAddress VARCHAR(200)
			DECLARE @AuthUserId int
			declare @URL VARCHAR(200)

			SET @URL =  
			CASE lower(@@servername)
				WHEN 'devcsdsqlv1\sql2012' 	THEN 'https://dev.csd.gov.za/SupplierRestriction'
				WHEN 'testcsdsqlv1\sql2012'	THEN 'https://test.csd.gov.za/SupplierRestriction'
				WHEN 'uatcsdsqlv1\sql2012' 	THEN 'http://uat.csd.gov.za/SupplierRestriction'
				WHEN 'uatcsdsqlv2\sql2012'	THEN 'http://uat.csd.gov.za/SupplierRestriction'
				WHEN 'prodcsdsqlv1\sql2012'	THEN 'https://secure.csd.gov.za/SupplierRestriction'
				WHEN 'prodcsdsqlv2\sql2012'	THEN 'https://secure.csd.gov.za/SupplierRestriction'
			END

		   select 
				@AuthRowNumber = [rowNumber]
				,@AuthName = [Name] +' '+ Surname       
				,@AuthEmailAddress = Email
				,@AuthUserId = UserID
			from #Authoriza 
			where @AuthIndex = rowNumber

			declare @body varchar(max) = '';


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
						<br />
						<div>
							Dear '+@AuthName+'
							<br />
							<p>  
								This is a reminder to authorise a restricted supplier/tender defaulter for removal.
							</p>
							<p><strong>Supplier Number:</strong> '+ @SupplierNumber +' </p>
							<p><strong>Legal Name:</strong> '+ @LegalName +' </p>
							<p><strong>Restricting OoS:</strong> '+ @RestrictionOos +' </p>
						</div>
						<p>  
						  Please login to CSD to view more details about this restriction.
						</p>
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

			EXEC msdb.dbo.sp_send_dbmail 
			 -- @from_address = 'CSD Team<csd.support@treasury.gov.za>',
			@profile_name ='DBMail', 
			@recipients= @AuthEmailAddress,
			@subject = @subject,
			@body = @body,
			@body_format = 'HTML'

			DECLARE @CommunicationTypeID int  = (Select top 1 t.CommunicationTypeID from MDCommunicationType  t where t.Code = '01')
			DECLARE @UserInboxIDOut uniqueidentifier  = null
			DECLARE @CreatedDate DateTime  = GETDate()

			exec AddUpdateUserInbox 
				@UserInboxID = null
			,@UserID = @AuthUserId --@UserID
			,@CommunicationTypeID = @CommunicationTypeID
			,@Email = @AuthEmailAddress
			,@CellphoneNumber = ''
			,@Body = @body
			,@IsRead = 0
			,@CreatedUserID = 0
			,@CreatedDate = @CreatedDate
			,@Subject = @subject
			,@UserInboxIDOut = @UserInboxIDOut
		END

		END

	drop table #SupRestriction
	
	drop table #Authoriza
END
GO
