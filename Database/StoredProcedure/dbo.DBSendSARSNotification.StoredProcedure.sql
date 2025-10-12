USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DBSendSARSNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================================
-- Author:		Thuli Chamane
-- Create date: 2015-08-25
-- Description:	Send email to Suppliers with Tax Certificates thats about to expire
-- Usage:		EXEC  [dbo].[DBSendSARSNotification]
-- ========================================================================================
CREATE PROCEDURE [dbo].[DBSendSARSNotification]
  @varID INT,
  @Email VARCHAR(500)

AS
BEGIN
	SET NOCOUNT ON;

		DECLARE @tableHTML NVARCHAR(MAX) ; 
		 SET @tableHTML = 
		 N'<html><body><table width="900" style="font-family:Verdana; font-size:10pt;">
			<tr>
				<td>
					<div style="border-width:2px; border-color:gray; border-style:solid;">
						<div style="margin:15px">
							<br>
							<img src="https://secure.csd.gov.za/Images/EmailBanner.jpg" width="900">
							<br><br>' + 
		   CAST(( 
		  SELECT MessageBody 
		   FROM NotificationLogSARSTax
		   where id = @varID
			 FOR XML PATH('div'), TYPE) AS NVARCHAR(MAX)) + N'<br>
							<img src="https://secure.csd.gov.za/Images/emailfooter.png" width="900">
							<br>
							<br>
							<br>
							<div style="text-align:center;"><b>DISCLAIMER:</b> This email and its contents are subject to our email legal notice which can be viewed at http://www.treasury.gov.za/Email_Disclaimer.html</div>
							<br>
						</div>
					</div>
				</td>
			</tr></table></body></html>'
     
		 EXEC msdb.dbo.sp_send_dbmail @recipients= @Email, 
		 @subject = 'SARS Notifications', 
		 @body = @tableHTML, 
		 @body_format = 'HTML', 
		 @profile_name = 'DBMail'; 
END
GO
