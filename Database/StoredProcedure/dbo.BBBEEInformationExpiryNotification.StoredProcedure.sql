USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[BBBEEInformationExpiryNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	Selects the supplier whose BBBEE certificates are about to expire and send emails 
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[BBBEEInformationExpiryNotification]
	@email_profile_name varchar (100) = 'CSD Development Mail' 
 AS 
 BEGIN
	SET NOCOUNT ON;

	 /**********************************************************************************
	***  Select the suppliers and contacts details to notify about certificate expiry
	***********************************************************************************/ 
	Declare @ExcludeCertificateTypeID int =  (select top 1  t.CertificateTypeID from MDBBBEECertificateType t where t.[Name] = 'None')
 

	select  
		ROW_NUMBER() over(order by EmailAddress) as rowNumber
		,s.SupplierNumber
		,d.LegalName 
		,   CASE   
			  WHEN cType.Code = '02' THEN bbbee.CertificateSignDate
			  ELSE bbbee.CertificateIssueDate
			END as CertificateIssueDate 
		,   CASE   
			  WHEN cType.Code = '02' THEN  convert(varchar, bbbee.SwornAffidavitExpiryDate , 106)
			  ELSE convert(varchar, bbbee.CertificateIssueExpiryDate , 106)
			END as CertificateIssueExpiryDate 
		,cType.Name  as CertificateType 
		,  CASE  
			  WHEN cType.Code = '03' THEN 'CIPC' 
			  WHEN cType.Code = '02' THEN bbbee.CertificateSignByName
			  ELSE sanas.Name 
			END as IssuedBy 
		,supplierContactsList.Name as FirstName
		,supplierContactsList.Surname as LastName
		,supplierContactsList.EmailAddress 
		,supplierContactsList.UserID
		,   CASE   
			  WHEN cType.Code = '02' THEN  DATEDIFF(DAY,GETDATE(),bbbee.SwornAffidavitExpiryDate ) 
			  ELSE DATEDIFF(DAY,GETDATE(),CertificateIssueExpiryDate ) 
			END as RemainingDaysBeforeExpiry 

		into #users
		from MasterSupplierIdentification s 
		INNER JOIN MasterSupplierDetail d on d.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID 
	-- Link Notifications 
		INNER JOIN  LinkMasterSupplierNotification linkNotification on linkNotification.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID	
		INNER JOIN MasterNotification MNotification on MNotification.MasterNotificationID = linkNotification.MasterNotificationID  and MNotification.IsActive = 1 
		INNER JOIN MDNotificationType ntype on ntype.NotificationTypeID = MNotification.NotificationTypeID  and ntype.Name = 'Do you want to be notified prior to your B-BBEE affidavit or certificate expiry?' 
	-- Link Certificate details
		INNER JOIN LinkMasterSupplierBBBEEDetails linkB on linkB.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID
		INNER JOIN MasterBBBEEDetails bbbee on bbbee.MasterBBBEEDetailsID = linkB.MasterBBBEEDetailsID  
		INNER JOIN MDBBBEECertificateType cType on cType.CertificateTypeID = bbbee.CertificateTypeID 
		LEFT JOIN MDSANASBBBEEVerificationAgency sanas on sanas.SANASBBBEEVerificationAgencyID = bbbee.SANASAccreditedAgencyID 
	-- Link contacts
		INNER JOIN ( 
			--Load all primary user  
			SELECT DISTINCT  
			A.MasterSupplierIdentificationID as  SupplierIdentificationID,CD.Name,CD.Surname,CD.Email as EmailAddress,CD.UserID
			FROM [dbo].[MasterSupplierIdentification] A WITH (NOLOCK)
			INNER JOIN [dbo].[LinkMasterSupplierUser] LMSU  WITH(NOLOCK)
				ON LMSU.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
				AND ISNULL(LMSU.IsActive,1) = 1
			INNER JOIN [dbo].[UserRole] UR WITH(NOLOCK) ON UR.RoleID = LMSU.RoleID
			INNER JOIN [dbo].[User] U WITH(NOLOCK) ON U.UserID = LMSU.UserID
			INNER JOIN [dbo].[ContactDetails] CD WITH(NOLOCK) ON CD.UserID = U.UserID
			WHERE UR.EventCode = 'ROLE_SUPPLIERASS_MAIN'

			 UNION -- combining these two queries also helps prevent duplicates 
			 --Load all BID office contacts
			SELECT DISTINCT lmsc.MasterSupplierID SupplierIdentificationID, mc.Name,mc.Surname,mc.EmailAddress, ISNULL(u.UserID,c.UserID) as UserID  
			FROM  MasterContact mc WITH (NOLOCK)
			INNER JOIN LinkMasterSupplierContact lmsc WITH (NOLOCK) ON lmsc.MasterContactID = mc.MasterContactID 
			LEFT JOIN LinkMasterContactType lmct WITH (NOLOCK)  ON lmct.MasterContactID = mc.MasterContactID
			INNER JOIN MDContactType mdct WITH (NOLOCK) ON mdct.ContactTypeID = lmct.ContactTypeID
			LEFT JOIN LinkMasterContactUser u  WITH (NOLOCK) ON u.MasterContactID = mc.MasterContactID
			LEFT JOIN ContactDetails c WITH (NOLOCK) ON c.Email = mc.EmailAddress
			WHERE  mdct.Name = 'Bid Office'
				and mc.IsActive = 1 
		 ) supplierContactsList on supplierContactsList.SupplierIdentificationID = s.MasterSupplierIdentificationID
 
	 where s.IsActive  = 1  
	 and ( (DATEDIFF(DAY,GETDATE(),bbbee.CertificateIssueExpiryDate ) = 30) or
	       (DATEDIFF(DAY,GETDATE(),bbbee.CertificateIssueExpiryDate ) = 7)  or
		   (DATEDIFF(DAY,GETDATE(),bbbee.CertificateIssueExpiryDate ) = 1) or		   
		   (DATEDIFF(DAY,GETDATE(),bbbee.SwornAffidavitExpiryDate  ) = 30) or
	       (DATEDIFF(DAY,GETDATE(),bbbee.SwornAffidavitExpiryDate ) = 7)  or
		   (DATEDIFF(DAY,GETDATE(),bbbee.SwornAffidavitExpiryDate ) = 1) )

     and cType.CertificateTypeID <> @ExcludeCertificateTypeID
	 order by supplierContactsList.EmailAddress 
  

   
	/****************************************************************************
	**************        Now go through the select suppliers and send emails
	*****************************************************************************/  
	declare @index int =0, @max int

	set @max = (select max(rowNumber) from #users)

	while(@index < @max)
		begin

			set @index = @index + 1
 
			DECLARE @rowNumber int 
			DECLARE @SupplierNumber VARCHAR(200) 
			DECLARE @LegalName VARCHAR(200) 
			DECLARE @CertificateIssueDate VARCHAR(200) 
			DECLARE @CertificateIssueExpiryDate VARCHAR(200) 
			DECLARE @CertificateType VARCHAR(200) 
			DECLARE @IssuedBy VARCHAR(200) 
			DECLARE @FirstName VARCHAR(200) 
			DECLARE @LastName VARCHAR(200) 
			DECLARE @EmailAddress VARCHAR(200) 
			DECLARE @UserID int = null
			DECLARE @RemainingDaysBeforeExpiry VARCHAR(200) = null
			select 
				@rowNumber = [rowNumber]
				,@SupplierNumber = [SupplierNumber]
				,@LegalName  = [LegalName]
				,@CertificateIssueDate  = [CertificateIssueDate]
				,@CertificateIssueExpiryDate  = [CertificateIssueExpiryDate]
				,@CertificateType  = [CertificateType]
				,@IssuedBy  = [IssuedBy]
				,@FirstName = [FirstName]
				,@LastName = [LastName]
				,@EmailAddress  = [EmailAddress]
				,@UserID = [UserID]
				,@RemainingDaysBeforeExpiry = [RemainingDaysBeforeExpiry]
			from #users 
			where @index = rowNumber
		
		  
			declare @body varchar(max) = '';
   
	/*********************************************************************************************
	**************        Prepare the email 
	**********************************************************************************************/ 
		 SET @body = '<table width="900" style="font-family:Verdana; font-size:10pt;">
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
								The '+@CertificateType+' issued by '+@IssuedBy+'  for '+@LegalName+' will be expired on '+@CertificateIssueExpiryDate+'. 
								You are required to update the B-BBEE information on CSD. 
							</p> 
							<br />
							<p>
							   <b><u>Note:</u></b>  suppliers with expired B-BBEE information are not considered by Organs of State for procurement opportunities. 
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
	 ' 
	/***********************************************************
	**************        END preparing the email body
	************************************************************/
		-- SETUP MAIL  
			DECLARE @subject nvarchar(max)  
			SET @subject = @SupplierNumber+' B-BBEE information to expire in '+ @RemainingDaysBeforeExpiry +' day(s)' 

		-- SEND MAIL 
			EXEC msdb.dbo.sp_send_dbmail 
				@profile_name = @email_profile_name,
				@recipients= @EmailAddress, 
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

	drop table #users
  
END
GO
