USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[HourlyRemoteServiceStatsNotification_DuringBusinessHours]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	  
-- =================================================================================================== 
CREATE   PROCEDURE [dbo].[HourlyRemoteServiceStatsNotification_DuringBusinessHours]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
AS 
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED

	DECLARE @emailRecipients VARCHAR(500) = 'adolf.mapadimeng@treasury.gov.za;';

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za;CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)
	DECLARE @Stats TABLE (
		d VARCHAR(100),
		Name VARCHAR(100),
		Total INT,
		Failed INT,
		FailedPerc DECIMAL(10, 3),
		Success INT,
		SuccessPerc DECIMAL(10, 3)
	)
	DECLARE @StartDate  DATE = GETDATE()
	DECLARE @EndDate  DATE = CAST(DATEADD(DAY, 1, GETDATE()) AS DATE)

	;WITH cte AS (
		SELECT 
			FORMAT(rsr.RequestDate, 'HH') AS 'DateTime',
			COUNT(*) AS 'Count',
			ISNULL(SUM(CASE WHEN rsr.RequestFailed = 1 THEN 1 END), 0) AS 'Failed',
			ISNULL(SUM(CASE WHEN rsr.RequestFailed = 0 THEN 1 END), 0) AS 'Success'
		FROM
			RemoteServiceRequest rsr WITH (NOLOCK)
			INNER JOIN RemoteService rs WITH (NOLOCK) ON rs.RemoteServiceID = rsr.RemoteServiceID
		WHERE 
			rsr.RequestDate >= @StartDate
			AND rsr.RequestDate <= @EndDate
		GROUP BY 
			FORMAT(rsr.RequestDate, 'HH')
	)

	INSERT INTO @Stats (d, Total, Failed, FailedPerc, Success, SuccessPerc)
	SELECT
		[DateTime], 
		[Count] AS 'Total',
		[Failed],
		CAST(([Failed] * 100.00) / [Count] AS DECIMAL(10, 3)) AS 'Failed %',
		[Success],
		CAST(([Success] * 100.00) / [Count] AS DECIMAL(10, 3)) AS 'Success %'
	FROM cte
	ORDER BY [DateTime] DESC

	SET @xml = CAST((
		SELECT
			d AS 'td',
			'',  
			'', 
			Total AS 'td',
			'', 
			Failed AS 'td',
			'', 
			FailedPerc AS 'td',
			'', 
			Success AS 'td',
			'', 
			SuccessPerc AS 'td'
		FROM @Stats
		ORDER BY d DESC
		FOR XML PATH('tr'), ELEMENTS
	) AS NVARCHAR(MAX))

	DECLARE @officeHoursTotal INT = (SELECT SUM(Total) FROM @Stats WHERE CAST(d AS INT) >= 7 AND CAST(d AS INT) <= 17)
	DECLARE @afterHoursTotal INT = (SELECT SUM(Total) FROM @Stats WHERE (CAST(d AS INT) >= 0 AND CAST(d AS INT) <= 6) OR (CAST(d AS INT) >= 18 AND CAST(d AS INT) <= 24))
	DECLARE @DailyTotal INT = (SELECT SUM(Total) FROM @Stats)

	SET @body = '<html><body> 
	<p>
		<b>Office hours Total: ' + CAST(ISNULL(@officeHoursTotal, 0) AS VARCHAR(10)) + '</b><br>
		<b>After hours Total: ' + CAST(ISNULL(@afterHoursTotal, 0) AS VARCHAR(10)) + '</b><br> 
		<b>Total for the day: ' + CAST(ISNULL(@DailyTotal, 0) AS VARCHAR(10)) + '</b><br> 
	</p>

	<table border="1">
		<tr>
			<th>Hour</th> 
			<th>Total</th>
			<th>Failed</th>
			<th>FailedPerc %</th>
			<th>Success</th>
			<th>SuccessPerc %</th>
		</tr>'

	--SET @xml = REPLACE(ISNULL(@xml, ''), '</td></tr><tr>', '</td></tr><tr><tr></tr><tr>');

	SET @body = @body + ISNULL(@xml, '') + '</table><br><br></body></html>'
 
	DECLARE @subject NVARCHAR(MAX)
	SET @subject = 'Hourly RemoteService Stats for Today ' + FORMAT(DATEADD(DAY, DATEDIFF(DAY, 0, GETDATE()), 0), 'dd-MM-yyyy') + FORMAT(GETDATE(), ' hh:mm') 

	EXEC msdb.dbo.sp_send_dbmail 
		@profile_name ='DBMail',
		@recipients = @emailRecipients,
		@subject = @subject,
		@body = @body,
		@body_format = 'HTML' ;
GO
