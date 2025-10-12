USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[HourlyRemoteServiceBreakdownStatsNotification_DuringBusinessHours]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	  
-- =================================================================================================== 
CREATE   PROCEDURE [dbo].[HourlyRemoteServiceBreakdownStatsNotification_DuringBusinessHours]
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
			rs.Name,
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
			rs.Name,
			FORMAT(rsr.RequestDate, 'HH')
	)

	INSERT INTO @Stats (d, Name, Total, Failed, FailedPerc, Success, SuccessPerc)
	SELECT
		[DateTime],
		Name,
		[Count] AS 'Total',
		[Failed],
		CAST(([Failed] * 100.00) / [Count] AS DECIMAL(10, 3)) AS 'Failed %',
		[Success],
		CAST(([Success] * 100.00) / [Count] AS DECIMAL(10, 3)) AS 'Success %'
	FROM cte
	ORDER BY [DateTime] DESC


--============================================================================================================
--=================================== CREATE HOURLY   DIVISION================================================
;WITH cte_HourOfDay AS (
  SELECT ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS h
  FROM (VALUES (0), (1), (2), (3), (4), (5), (6), (7), (8), (9), (10), (11), (12), (13), (14), (15), (16), (17), (18), (19), (20), (21), (22), (23), (24)) AS numbers(number)
)
INSERT INTO @Stats (d, Name, Total, Failed, FailedPerc, Success, SuccessPerc)
SELECT
  cast( RIGHT('0' + CAST(h AS VARCHAR(2)), 2) AS varchar(2) ) +'0' ,
  null, null, null, null, null, null
FROM cte_HourOfDay
where cast( RIGHT('0' + CAST(h AS VARCHAR(2)), 2) AS varchar(2) )  in ( select d from @Stats  )
--============================================================================================================
--============================================================================================================


--============================================================================================================
--=================================== CSD REPORTS================================================
;WITH cte AS (

		 select  
			  FORMAT ( l.ExecutionDateTime , 'HH') as 'DateTime' -- CAST(l.ExecutionDateTime as date)  'Date',
			--, count(*) as 'Count'--DATEPART(hour,l.ExecutionDateTime)  'Hour' , count(*) 'Total' 
			, (
				select count(*) 
				from [log] ll with(nolock) 
				where ll.logger like '%report%'
				and ll.Thread ='Error' 
				and cast(ll.[Date] as date ) = cast( GETDATE() as date)
				and FORMAT ( l.ExecutionDateTime , 'HH') = FORMAT ( ll.[Date] , 'HH')  
			) 'Failed'
		    ,ISNULL(count(*) , 0 ) as 'Success'
		from [PRODCSDSQLV1\SQL2012].CentralSupplierAudit.dbo.UsageLog l with(nolock) 
		where cast(l.ExecutionDateTime as date ) = cast(  GETDATE() as date) 	
		group  by  FORMAT ( l.ExecutionDateTime , 'HH')  
	  
		 
	)
	 
	INSERT INTO @Stats(d ,Name,Total , Failed  ,FailedPerc  ,Success  , SuccessPerc )
	 
	select [DateTime], 'CSD Reports',  (Failed+Success )  as 'Total', 
	[Failed]
	, cast(  (([Failed]* 100.00 ) /(Failed+Success ) ) as decimal(10,3)) as 'Failed %',
	[Success] as 'Success',
	cast(  (( Success * 100.00) /(Failed+Success ) ) as decimal(10,3)) as 'Success %'

	from cte 
	--Order by [DateTime] DESC
--============================================================================================================
--============================================================================================================





	SET @xml = CAST((
		SELECT
			d AS 'td',
			'', 
			Name AS 'td',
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
	 

	<table border="1">
		<tr>
			<th>Hour</th>
			<th>Name</th>
			<th>Total</th>
			<th>Failed</th>
			<th>FailedPerc %</th>
			<th>Success</th>
			<th>SuccessPerc %</th>
		</tr>'

	--SET @xml = REPLACE(ISNULL(@xml, ''), '</td></tr><tr>', '</td></tr><tr><tr></tr><tr>');

	SET @body = @body + ISNULL(@xml, '') + '</table><br><br></body></html>'
 
	DECLARE @subject NVARCHAR(MAX)
	SET @subject = 'Hourly RemoteService Breakdown Stats for Today ' + FORMAT(DATEADD(DAY, DATEDIFF(DAY, 0, GETDATE()), 0), 'dd-MM-yyyy') + FORMAT(GETDATE(), ' hh:mm') 

	EXEC msdb.dbo.sp_send_dbmail 
		@profile_name ='DBMail',
		@recipients = @emailRecipients,
		@subject = @subject,
		@body = @body,
		@body_format = 'HTML' ;
GO
