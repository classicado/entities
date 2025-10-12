USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[NotifyOoSUerWhenPasswordAboutToExpire]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	 
-- =============================================
-- [RPTSupplierSearchRFQQueryParameters]  
CREATE PROCEDURE [dbo].[NotifyOoSUerWhenPasswordAboutToExpire]
	@email_profile_name varchar (100) = 'DBMail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
 BEGIN
	SET NOCOUNT ON;


	

		-- Get all the users 
		SELECT 
		    DATEADD(day, URS.PasswordExpDay, PH.CreateDate)  AS DateExp
		   ,PH.PasswordHistoryID
		   ,C.UserID
           ,C.Name + ' ' + C.Surname as UserName
		   ,c.Email
           ,C.CellphoneNumber AS ContactNumber   
		INTO #TempUsersToNotify
        FROM
            [dbo].[ContactDetails] C WITH (NOLOCK)
        INNER JOIN [dbo].[User] U WITH (NOLOCK) ON U.UserID = C.UserID
                                                   AND U.IsActive = 1
		INNER JOIN [dbo].PasswordHistory PH WITH (NOLOCK) ON U.UserID = PH.UserID
                                                   AND PH.PasswordHistoryID  = (SELECT MAX(PasswordHistoryID) FROM PasswordHistory WHERE UserID = U.UserID)
        INNER JOIN [dbo].[LinkOrganOfStateUser] LOSU ON LOSU.UserID = U.UserID
		INNER JOIN [dbo].[UserRole] URS ON URS.RoleID = LOSU.RoleID 
       	LEFT JOIN [dbo].[MDGovernmentType] A ON A.[GovernmentTypeID] = LOSU.[OrganOfStateID]
        WHERE DATEDIFF(day,getdate(), DATEADD(day, URS.PasswordExpDay, PH.CreateDate)) <= 5 AND PH.PasswordAlertDays IS NULL 


		SELECT ROW_NUMBER() over(order by UserID) as rowNumber,   
		    DateExp
		   ,PasswordHistoryID
		   ,UserID
           ,UserName
           ,Email
           ,ContactNumber INTO #UsersToNotify FROM  #TempUsersToNotify

		declare @index int = 0, @max int
		set @max = (select max(rowNumber) from #UsersToNotify)

		while(@index < @max)
		BEGIN
			set @index = @index + 1
			DECLARE @rowNumber int 
			DECLARE @passwordhistid int 
			DECLARE @UserName VARCHAR(200)  = null  
			DECLARE @DateExpt datetime = null
			DECLARE @EmailAddress VARCHAR(200)  = null  
			DECLARE @UserIds VARCHAR(200)  = null  

		    declare @AuthIndex int =0, @AuthMax int
			set @AuthMax = (select max(rowNumber) from #UsersToNotify)

			select 
				     @rowNumber = [rowNumber]
				    ,@UserName =  UserName       
				    ,@DateExpt = DateExp
					,@EmailAddress = Email
					,@PasswordHistId = PasswordHistoryID
					,@UserIds = UserID
			from #UsersToNotify 
			where @index = rowNumber

			DECLARE @subject nvarchar(max)
			SET @subject = 'Password is about to expire : ' + @UserName +' ' + CONVERT (VARCHAR, getdate(),100)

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
												Dear '+ @UserName +'
												<br />
												<p>  
													Your password is about to expire - ' + CONVERT (VARCHAR, @DateExpt,100) + '. Please reset before it expires.
												</p>									
											</div>
					     					<p>  
												    For more details please login to CSD.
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
						@recipients= @EmailAddress,
						@subject = @subject,
						@body = @body,
						@body_format = 'HTML'

						DECLARE @CommunicationTypeID int  = (Select top 1 t.CommunicationTypeID from MDCommunicationType  t where t.Code = '01')
						DECLARE @UserInboxIDOut uniqueidentifier  = null
						DECLARE @CreatedDate DateTime  = GETDate()

						exec AddUpdateUserInbox 
							@UserInboxID = null
						,@UserID = @UserIds
						,@CommunicationTypeID = @CommunicationTypeID
						,@Email = @EmailAddress
						,@CellphoneNumber = ''
						,@Body = @body
						,@IsRead = 0
						,@CreatedUserID = 0
						,@CreatedDate = @CreatedDate
						,@Subject = @subject
						,@UserInboxIDOut = @UserInboxIDOut


						UPDATE [dbo].PasswordHistory SET PasswordAlertDays = 1 WHERE PasswordHistoryID = @PasswordHistId
		END



		IF OBJECT_ID('tempdb..#TempUsersToNotify') IS NOT NULL
					DROP TABLE #TempUsersToNotify;
		IF OBJECT_ID('tempdb..#UsersToNotify') IS NOT NULL
					DROP TABLE #UsersToNotify;
		
END
GO
