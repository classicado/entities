USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DailyRFQStatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author: Nokwanda Ximba
-- Create date: 18-07-2019
-- Description:	Selects the supplier whose BBBEE certificates are about to expire and send emails 

-- Author: Ntokozo Ngwenya
-- Create date: 22-01-2024
-- Description:	Selects the supplier whose BBBEE certificates are about to expire and send emails 
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[DailyRFQStatsNotification]
	@email_profile_name varchar (100) = 'DBMail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
 BEGIN
		SET NOCOUNT ON;
		DECLARE @emailRecipients VARCHAR(500) ;
		SET @emailRecipients =  
		CASE lower(@@servername)
			WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za; ntokozo.ngwenya@treasury.gov.za;'
			WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za; CSD.Support@treasury.gov.za;'
			WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za' 
		END
		DECLARE @xml NVARCHAR(MAX) ;
		DECLARE @body NVARCHAR(MAX);
		DECLARE @bodyMsg nvarchar(max);
		DECLARE @subject nvarchar(max);
		DECLARE @tableHTML nvarchar(max);
		 
		SET  @xml = CAST(( SELECT   
		  t.Name  AS 'td'
		  ,'' , r.OOsRFQCode AS 'td'
		  ,'' , r.StartDate AS 'td'
		  ,'' , r.ClosingDate AS 'td'
		  ,'' , (SELECT COUNT(*) FROM LinkSupplierRFQ l WITH(NOLOCK) WHERE l.RFQID = r.RFQID )  AS 'td' 

		FROM RFQ r
		INNER JOIN MDGovernmentType t WITH(NOLOCK) ON t.GovernmentTypeID = r.OOSPublisherID
		WHERE FORMAT ( CreatedDate, 'dd-MM-yyyy') =  FORMAT(DATEADD(DAY, DATEDIFF(DAY,0,GETDATE()),-1) , 'dd-MM-yyyy')


		FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

		DECLARE @TotalSumSuppliersInvited int = (SELECT SUM(1) FROM RFQ R
		INNER JOIN LinkSupplierRFQ L WITH(NOLOCK) ON L.RFQID=R.RFQID
		WHERE FORMAT ( R.CreatedDate, 'dd-MM-yyyy') =  FORMAT(DATEADD(DAY,DATEDIFF(DAY,0,GETDATE()),-1) , 'dd-MM-yyyy')) 

		DECLARE @TotalSumRFQsCREATED INT = (SELECT COUNT(0) FROM RFQ WHERE FORMAT ( CreatedDate, 'dd-MM-yyyy') =  FORMAT ( DATEADD(DAY, DATEDIFF(DAY,0,GETDATE()),-1) , 'dd-MM-yyyy'))
		
		IF @TotalSumRFQsCREATED > 0
			BEGIN

				SET @body ='<html><body>
							<p><b> RFQs created for    '+ FORMAT ( DATEADD(DAY,DATEDIFF(DAY,0,GETDATE()),-1) , 'dd-MM-yyyy')  +' </b></p><br/>
							<p><b> Total invited suppliers:   '+ CAST( @TotalSumSuppliersInvited AS varchar(10))+ ' </b></p><br/>
							<p><b> Total created RFQs:   '+ CAST( @TotalSumRFQsCREATED as varchar(10))+ ' </b></p><br/>'
 
				SET @body = @body + '<table border = 1><tr><th> Oos Publisher </th>
														<th> RFQ Number </th> 
														<th> RFQ Open Date </th> 
														<th> RFQ Closing date </th>
														<th> Nr of suppliers invited </th></tr>'    
				SET @body = @body + @xml +' </table> '
				SET @body = @body + '<br/><br/></body></html>'
				SET @subject = 'Daily Stats for created RFQs   '+ FORMAT ( GETDATE() , 'dd-mm-yy HH:mm') 
   
				EXEC msdb.dbo.sp_send_dbmail 
				@profile_name ='DBMail', 
				@recipients= @emailRecipients,
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML'

			END
		ELSE
			BEGIN
				SET @body ='<html><body><H2> No Record Found. </H2></body></html>'		
				SET @subject = 'Daily Stats for created RFQs  '+ FORMAT ( GETDATE() , 'dd-mm-yy HH:mm') 
				EXEC msdb.dbo.sp_send_dbmail 
				@profile_name ='DBMail', 
				@recipients= @emailRecipients,
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML'

			END

END
GO
