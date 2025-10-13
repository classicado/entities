USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[RFQ_EMAIL_INVITATION_CONTENT_FUNC]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   FUNCTION [dbo].[RFQ_EMAIL_INVITATION_CONTENT_FUNC] 
(
	
	@LegalName nvarchar(250),
	@OOsRFQCode nvarchar(250),
	@Title nvarchar(250),
	@GeneralInformation nvarchar(250),
	@OOSname nvarchar(250),
	@StartDate datetime,
	@ClosingDate datetime,
	@ValidityDate datetime,
	@FirstName nvarchar(250),
	@LastName nvarchar(250),
	@IsThereBriefingSessionStr nvarchar(250),
	@Status nvarchar(50) 
)
RETURNS nvarchar(max)
AS
BEGIN
	
	DECLARE @emailContent nvarchar(max)
    DECLARE @message1 nvarchar(max)=''
    DECLARE @ImageHtmlTag nvarchar(250) 
	DECLARE @ServerName NVARCHAR(128);

	IF @ServerName = LOWER('DEVCSDSQLV1\SQL2012')
	BEGIN
		SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerDev.jpg" width="900" />';
	END
	ELSE IF @ServerName = LOWER('UATCsdSqlV2\SQL2012')
	BEGIN
		SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerUat.jpg" width="900" />';
	END
		ELSE IF @ServerName = LOWER('UATCsdSqlV2\SQL2012') OR @ServerName = LOWER('UATCsdSqlV1\SQL2012')
	BEGIN
		SET @ImageHtmlTag = '<img src="https://uat.csd.gov.za/Images/WarningEmailBannerTest.jpg" width="900" />';
	END

    
	if @Status='OpenNotification'
	begin  
		SET @message1 = '<p> You are invited to participate in this RFQ process as a potential supplier - '+ @LegalName + '.</p>' -- @Title;
		SET @message1 = @message1 + '<p><strong> RFQ Number:</strong> '+ @OOsRFQCode + '<br/></p>'
		SET @message1 = @message1 + '<p><strong> RFQ Title:</strong> '+ @Title + '<br/></p>'
		SET @message1 = @message1 + '<p><strong> RFQ Description:</strong><br/> '
		SET @message1 = @message1 + @GeneralInformation  + '</p>'
		SET @message1 = @message1 + '        <table style="border-width:1px; border-color:gray; border-style:solid;">
			<thead style="background-color: #dddddd">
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
			</thead>
			<tbody>
				<tr style="border-width:1px; border-color:gray; border-style:solid;">
					<td style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + @OOSname + '</td>
					<td style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT(@StartDate, 'dd-MM-yyyy HH:mm') + '</td>
					<td style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT(@ClosingDate, 'dd-MM-yyyy HH:mm') + '</td>
					<td style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + FORMAT(@ValidityDate, 'dd-MM-yyyy') + '</td>
					<td style="padding:3px;border-width:1px; border-color:gray; border-style:solid;text-align:left">' + @IsThereBriefingSessionStr + '</td>
				</tr>
			</tbody>
		</table>
		<p><strong>Please Note: </strong>The RFQ validity date begins after the closing date.</p>';
		SET @emailContent = @message1;
	end

	if @Status='NotAwardedNotification'
	begin  
		SET @message1 = '<table width="900" style="font-family:Verdana; font-size:10pt;" align="left">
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
						</table>';
		SET @emailContent = @message1;
	end
   
	
	RETURN @emailContent
END
GO
