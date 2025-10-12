USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DBSendRestrictedSuppliersIssues]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================================
-- Author:		Thuli Chamane
-- Create date: 2015-08-25
-- Description:	Send email to Suppliers with Tax Certificates thats about to expire
-- Usage:		EXEC  [DBSendRestrictedSuppliersIssues]
-- ========================================================================================
CREATE PROCEDURE [dbo].[DBSendRestrictedSuppliersIssues]

AS
BEGIN
	SET NOCOUNT ON;

					IF OBJECT_ID('tempdb..#Now') IS NOT NULL
					DROP TABLE #Now;



	DECLARE @date VARCHAR(15) = (SELECT REPLACE(convert(DATE,getdate()),'-','_'))
	DECLARE @FileAttach  Nvarchar(250) =(SELECT CASE lower(@@servername)
										WHEN 'devcsdsqlv1\sql2012'
											THEN (select 'G:\RestrictedSuppliers\IssuesPath\RestrictedSupplierIssues_' + @date +'.xlsx')
										WHEN 'testcsdsqlv1\sql2012'
											THEN (select  '\\devcsdsqlv1\CSDAdmin\CSDRestrictedSuppliers_Test\Issues\RestrictedSupplierIssues_' + @date +'.xlsx')
										WHEN 'uatcsdsqlv2\sql2012'
											THEN (select  '\\devcsdsqlv1\CSDAdmin\CSDRestrictedSuppliers_UAT\Issues\RestrictedSupplierIssues_' + @date +'.xlsx')
										WHEN 'prodcsdsqlv2\sql2012'
											THEN (select  '\\devcsdsqlv1\CSDAdmin\CSDRestrictedSuppliers\Issues\RestrictedSupplierIssues_' + @date +'.xlsx')
									END)


	DECLARE @copyrecipients nvarchar(max)  = (SELECT CASE lower(@@servername)
										WHEN 'devcsdsqlv1\sql2012'
											THEN 'Joseph.Moloto@treasury.gov.za'
										WHEN 'testcsdsqlv1\sql2012'
											THEN 'thulisile.chamane@avanade.com'
										WHEN 'uatcsdsqlv2\sql2012'
											THEN 'thulisile.chamane@avanade.com'
										WHEN 'prodcsdsqlv2\sql2012'
											THEN 'Lani.Coetzee@treasury.gov.za;Valieta.Barnard@treasury.gov.za;Glory.Limane@treasury.gov.za;'
									END)

	DECLARE @email nvarchar(max) = (SELECT CASE lower(@@servername)
										WHEN 'devcsdsqlv1\sql2012'
											THEN 'thulisile.chamane@avanade.com'
										WHEN 'testcsdsqlv1\sql2012'
											THEN 'j.n.moloto@accenture.com'
										WHEN 'uatcsdsqlv2\sql2012'
											THEN 'j.n.moloto@accenture.com'
										WHEN 'prodcsdsqlv2\sql2012'
											THEN 'Tumelo.Ntlaba@treasury.gov.za;business.support@csd.gov.za;'
									END)


		DECLARE @bodyMsg nvarchar(max)
		DECLARE @subject nvarchar(max)
		DECLARE @tableHTMLa nvarchar(max)
		DECLARE @tableHTML nvarchar(max)

		SET @subject = 'Restriced suppliers upload feedback'





		SELECT Name,IdentificationNumber,Reason,PeriodFrom,PeriodTo,AuthorisedBy,TypeOfIssue  
		INTO #SendMail
		from SSISRestrictedSuppliers  
		WHERE (readyforupload = 0 AND TypeOfIssue IS NOT NULL) 
		UNION 
		SELECT Name,IdentificationNumber,Reason,PeriodFrom,PeriodTo,AuthorisedBy,TypeOfIssue  
		FROM SSISRestrictedSuppliers  
		WHERE (IssuesIdentified = 1 AND TypeOfIssue IS NOT NULL) 
		UNION 
		SELECT Name,IdentificationNumber,Reason,PeriodFrom,PeriodTo,AuthorisedBy,TypeOfIssue  
		FROM SSISRestrictedSuppliers  
		WHERE  (readyforupload = 1 AND IssuesIdentified = 0 AND TypeOfIssue IS NOT NULL)

		Declare @linecount INT =  (select count(1) from #SendMail)



IF @linecount = 0
BEGIN

	select 1 as RowIdent, 'Dear Sir/Madam' as name into #NowP
	union 
	select 2, '   '
	union 
	select 3, '   '
	union
	select 4, 'Please note that the upload of the restricted suppliers has been done.'
	union
	select 5, 'There were no record issues detected.'
	union 
	select 11, '   '
	union 
	select 12, '   '
	union
	select 13, 'Regards,'
	union
	select 14, 'CSD Team'


	SET @tableHTML = 
		 N'<html><body><table width="900" style="font-family:Verdana; font-size:10pt;">
			<tr>
				<td>
					<div style="border-width:2px; border-color:gray; border-style:solid;">
						<div style="margin:15px">
							<br>
							<img src="https://secure.csd.gov.za/Images/EmailBanner.jpg" width="900">
							<br>
							<br>' + 
					   N'<style type="text/css">
						#box-table
						{
						font-family: "Lucida Sans Unicode", "Lucida Grande", Sans-Serif;
						font-size: 12px;
						text-align: left;
						border-collapse: collapse;
						border-top: 7px solid #fff;
						border-bottom: 7px solid #fff;
						}
						#box-table th
						{
						font-size: 13px;
						font-weight: normal;
						background: #fff;
						border-right: 2px solid #fff;
						border-left: 2px solid #fff;
						border-bottom: 2px solid #fff;
						color: #039;
						}
						#box-table td
						{
						border-right: 1px solid #fff;
						border-left: 1px solid #fff;
						border-bottom: 1px solid #fff;
						color: white;
						}
						tr:nth-child(odd) { background-color:#fff; }
						tr:nth-child(even) { background-color:#fff; } 
						</style>'+ 
						N'<table id="box-table" >'  +
					CAST ( (
								SELECT Name FROM #NowP ORDER BY RowIdent
								FOR XML PATH('tr'), TYPE 
								) AS NVARCHAR(MAX) ) +
						N'</table>' +
						 N'<br>
							<img src="https://secure.csd.gov.za/Images/emailfooter.png" width="900">
							<br>
							<br>
							<br>
							<div style="text-align:center;"><b>DISCLAIMER:</b> This email and its contents are subject to our email legal notice which can be viewed at http://www.treasury.gov.za/Email_Disclaimer.html </div>
							<br>
						</div>
					</div>
				</td>
			</tr></table></body></html>'

	EXEC msdb.dbo.sp_send_dbmail 
		@profile_name ='DBMail',
		@recipients= @email,
		@copy_recipients = @copyrecipients,
		@IMPORTANCE ='HIGH',
		@subject = @subject,
		@body = @tableHTML,
		@body_format = 'HTML' ;


					IF OBJECT_ID('tempdb..#Now') IS NOT NULL
					DROP TABLE #NowP;

	END 
	ELSE BEGIN

	select 1 as RowIdent, 'Dear Sir/Madam' as name into #NowF
	union 
	select 2, '   '
	union 
	select 3, '   '
	union
	select 4, 'Please note that the upload of the restricted suppliers has been done.'
	union
	select 5, 'Records that failed verification are attached and can be accessed from the CSD upload site: https://upload.csd.gov.za/#/CSDRestrictedSuppliers/'
	union
	select 6, 'You will notice that a column named TypeOfIssue has been added as the last column' 
	union
	select 7, 'which will shed light on what issues were picked up.' 
	union
	select 8, 'For Suppliers with date issues, please note that for now they have been defaulted to a probation for a year.'
	union
	select 9, 'As for the identification numbers, have a look at them and update accordingly'
	union
	select 10, 'We would appreciate an updated version of the file received with corrections for the affected suppliers as soon as possible.'
	union 
	select 11, '   '
	union 
	select 12, '   '
	union
	select 13, 'Regards,'
	union
	select 14, 'CSD Team'


	SET @tableHTML = 
		 N'<html><body><table width="900" style="font-family:Verdana; font-size:10pt;">
			<tr>
				<td>
					<div style="border-width:2px; border-color:gray; border-style:solid;">
						<div style="margin:15px">
							<br>
							<img src="https://secure.csd.gov.za/Images/EmailBanner.jpg" width="900">
							<br>
							<br>' + 
					   N'<style type="text/css">
						#box-table
						{
						font-family: "Lucida Sans Unicode", "Lucida Grande", Sans-Serif;
						font-size: 12px;
						text-align: left;
						border-collapse: collapse;
						border-top: 7px solid #fff;
						border-bottom: 7px solid #fff;
						}
						#box-table th
						{
						font-size: 13px;
						font-weight: normal;
						background: #fff;
						border-right: 2px solid #fff;
						border-left: 2px solid #fff;
						border-bottom: 2px solid #fff;
						color: #039;
						}
						#box-table td
						{
						border-right: 1px solid #fff;
						border-left: 1px solid #fff;
						border-bottom: 1px solid #fff;
						color: white;
						}
						tr:nth-child(odd) { background-color:#fff; }
						tr:nth-child(even) { background-color:#fff; } 
						</style>'+ 
						N'<table id="box-table" >'  +
					CAST ( (
								SELECT Name FROM #NowF ORDER BY RowIdent
								FOR XML PATH('tr'), TYPE 
								) AS NVARCHAR(MAX) ) +
						N'</table>' +
						 N'<br>
							<img src="https://secure.csd.gov.za/Images/emailfooter.png" width="900">
							<br>
							<br>
							<br>
							<div style="text-align:center;"><b>DISCLAIMER:</b> This email and its contents are subject to our email legal notice which can be viewed at http://www.treasury.gov.za/Email_Disclaimer.html </div>
							<br>
						</div>
					</div>
				</td>
			</tr></table></body></html>'



	EXEC msdb.dbo.sp_send_dbmail 
		@profile_name ='DBMail',
		@recipients= @email,
		@copy_recipients = @copyrecipients,
		@file_attachments = @FileAttach,
		@IMPORTANCE ='HIGH',
		@subject = @subject,
		@body = @tableHTML,
		@body_format = 'HTML' ;


					IF OBJECT_ID('tempdb..#Now') IS NOT NULL
					DROP TABLE #NowF;
	END
END

GO
