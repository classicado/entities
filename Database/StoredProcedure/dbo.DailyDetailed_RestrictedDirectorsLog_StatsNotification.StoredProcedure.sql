USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DailyDetailed_RestrictedDirectorsLog_StatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Ntokozo
-- Create date: 21-02-2024
-- Description:	 
--  EXEC [dbo].[DailyDetailed_RestrictedDirectorsLog_StatsNotification] 'CSD Development Mail','CSD Info <csd.info@csd.gov.za >'
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[DailyDetailed_RestrictedDirectorsLog_StatsNotification]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
  
	SET NOCOUNT ON;

	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
  
	declare @emailRecipients VARCHAR(500) ;

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za; CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END

	--SET @emailRecipients =  'Nokwanda.Ximba@treasury.gov.za;';
	 --SET @emailRecipients =  'adolf.mapadimeng@treasury.gov.za';
 
	--------------------------------------------------------------------------

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)
	DECLARE @Stats TABLE(d VARCHAR(100), Total INT, Failed INT ,FailedPerc INT ,Success INT , SuccessPerc INT 
	
	)
	DECLARE @StartDate  date =   cast( DATEADD(DAY, -1,GETDATE()) as date) 
	DECLARE @EndDate  date =  cast ( GETDATE()  as date)     -- '20210101';
	DECLARE @DateFilter  date =  cast ( GETDATE()  as date)
	DECLARE @hour int = (FORMAT ( GETDATE() , 'HH') - 1)


	if @hour = -1
	begin
		set	@hour = 23
		set @DateFilter = cast( DATEADD(DAY, -1,GETDATE()) as date) 
	end
		
		DROP TABLE IF EXISTS  #temptbFirstD 
		SELECT DISTINCT TRIM(SUBSTRING (RequestMessage, 50,14))AS RegistrationNumber,   ExceptionMessage, RequestDate
		INTO #temptbFirstD
		FROM RemoteServiceRequest WITH ( NOLOCK) 
		WHERE RemoteServiceID =6
		AND RequestFailed = 1
		AND cast ( RequestDate  as date) = cast ( GETDATE()  as date)

		DROP TABLE IF EXISTS #temptbSECD
		SELECT DISTINCT B.SupplierNumber, A.SACompanyNumber
		INTO #temptbSECD
		FROM MasterSupplierDetail A, MasterSupplierIdentification B
		WHERE A.MasterSupplierIdentificationID = B.MasterSupplierIdentificationID
		AND A.SACompanyNumber IN (SELECT DISTINCT RegistrationNumber FROM #temptbFirstD)

		DROP TABLE IF EXISTS #temptbFirstSec

		SELECT  DISTINCT  B.SupplierNumber,A.RegistrationNumber, COUNT (A.ExceptionMessage ) AS ErrorCount,  A.ExceptionMessage , DATEPART(hour,A.RequestDate) AS 'Hour' 
		INTO #temptbFirstSecD
		FROM #temptbSECD B, #temptbFirstD A
		WHERE B.SACompanyNumber = A.RegistrationNumber
		GROUP BY B.SupplierNumber,A.RegistrationNumber, A.ExceptionMessage, A.RequestDate

		SELECT DISTINCT
		[Hour], ExceptionMessage ,  COUNT (ExceptionMessage ) AS ErrorCount,
	
		SupplierNumber = STUFF((
		SELECT  DISTINCT ', ' + o2.SupplierNumber
		FROM #temptbFirstSecD o2
		WHERE o1.[Hour] = o2.[Hour] 
		FOR XML PATH('')), 1, 2, ''),

		RegistrationNumber = STUFF((
		SELECT  DISTINCT', ' +  o2.RegistrationNumber 
		FROM #temptbFirstSecD o2
		WHERE o1.[Hour] = o2.[Hour] 
		FOR XML PATH('')), 1, 2, '')

	    INTO #TempLastRestrictedDirect
		FROM #temptbFirstSecD o1 GROUP BY [Hour], ExceptionMessage 




 	SET @xml = CAST(( SELECT 
	'' ,  [Hour]  AS 'td'
	, '' ,  ExceptionMessage AS 'td'
	,'' ,   ErrorCount AS 'td'
	,'',  SupplierNumber AS 'td'
	,'' ,  RegistrationNumber AS 'td'
	
	FROM #TempLastRestrictedDirect   order by [Hour] desc
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

  --  select @xml

	--DECLARE @totalErros int = (select sum(ErrorCount) from  #MyTempTable2);
	DECLARE @officeHoursTotal int = (select sum( ErrorCount ) from  #TempLastRestrictedDirect where  ([hour] >=  7 and [hour] <=  17)  );
	DECLARE @afterHoursTotal int = (select sum( ErrorCount) from  #TempLastRestrictedDirect where  (([hour] >=  0 and [hour] <=  6) or ([hour] >=  18 and [hour] <=  24)) );
	DECLARE @DailyTotal int = (select sum( ErrorCount ) from  #TempLastRestrictedDirect );

	SET @body ='<html>
	<head>
		<title></title>
		<style>
			.table {
				display: block;
				max-width: 70%;
				overflow: scroll; <!-- Available options: visible, hidden, scroll, auto -->
			}
			table { width: 70%; }
			table td  { overflow-wrap: anywhere; }
		</style>
	</head>
	<body> 
	<p>
		<b> Office hours Total : '+ CAST( isnull(@officeHoursTotal,0) as varchar(10))  +'<b> <br>
		<b> After hours Total : '+ CAST( isnull(@afterHoursTotal,0) as varchar(10))  +'<b> <br> 
		<b> Total for the day : '+ CAST( isnull(@DailyTotal,0) as varchar(10))  +'<b> <br> 
	</p>

	<table border ="1" style="width: 70%; border-collapse: collapse;" class="table">  
	<tr>
	<th> Hour </th> 
	<th style="word-wrap: break-word; max-width:20%; max-height:100px;"> Error </th> 
	<th> Error Count </th>
	<th> Supplier Number </th>
	<th> Certificate Number </th>
		
	</tr>'     
	SET @body = @body + isnull(@xml,'') + '<tfoot><tr><th id="total" colspan="2" style="text-align: left;" >Grand Total :</th><td>'+ CAST( isnull(@DailyTotal,0) as varchar(100)) +'</td></tr></tfoot>' +'</table> 
	<br><br> 
	</body></html>
	 '

 --------------------------------------------------------------------------

	DECLARE @subject nvarchar(max)
	SET @subject = 'Daily Restricted Director Errors Log message for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') + ' Total: '+ CAST( isnull(@DailyTotal,0) as varchar(100))
	 
	EXEC msdb.dbo.sp_send_dbmail 
	--@from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML';


		DROP TABLE #temptbFirstD
		DROP TABLE #temptbFirstSecD
		DROP TABLE #temptbSECD
		DROP TABLE #TempLastRestrictedDirect
GO
