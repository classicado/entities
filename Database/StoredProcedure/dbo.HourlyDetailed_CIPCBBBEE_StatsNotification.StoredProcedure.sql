USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[HourlyDetailed_CIPCBBBEE_StatsNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Ntokozo
-- Create date: 21-02-2024
-- Description:	 
--  EXEC [dbo].[HourlyDetailed_CIPCBBBEE_StatsNotification] 'CSD Development Mail','CSD Info <csd.info@csd.gov.za >'
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[HourlyDetailed_CIPCBBBEE_StatsNotification]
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

	IF OBJECT_ID('tempdb..#TempDestinationTable') IS NOT NULL DROP TABLE #TempDestinationTable
	
	SELECT COUNT(A.SupplierNumber)As ErrorCount, A.SupplierNumber, C.CertificateNumber,E.SACompanyNumber,B.ExceptionMessage, DATEPART(hour,b.RequestDate) AS 'Hour' , b.RequestDate
	INTO #TempDestinationTable
	FROM MasterSupplierIdentification A, RemoteServiceRequest B,MasterBBBEEDetails C, LinkMasterSupplierBBBEEDetails D,MasterSupplierDetail E
	WHERE A.MasterSupplierIdentificationID =B.MasterSupplierIdentificationID
	AND A.MasterSupplierIdentificationID = D.MasterSupplierIdentificationID
	AND A.MasterSupplierIdentificationID = E.MasterSupplierIdentificationID
	AND D.MasterBBBEEDetailsID = C.MasterBBBEEDetailsID
	AND B.RemoteServiceID = 13
	AND B.RequestFailed = 1
	AND E.IDTypeID = 4
	AND cast (  b.RequestDate  as date) = cast ( GETDATE()  as date)

	GROUP BY A.SupplierNumber,A.SupplierNumber, C.CertificateNumber,E.SACompanyNumber,B.ExceptionMessage,  b.RequestDate
	ORDER BY COUNT(A.SupplierNumber) DESC;

	
	 
  
 	SET @xml = CAST(( SELECT 
	'' ,  [Hour]  AS 'td'
	, '' ,  ExceptionMessage AS 'td'
	,'' ,   ErrorCount AS 'td'
	,'',  SupplierNumber AS 'td'
	,'' ,  SACompanyNumber AS 'td'
	
	FROM #TempDestinationTable   order by [Hour] desc
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

  --  select @xml

	--DECLARE @totalErros int = (select sum(ErrorCount) from #MyTempTable2);
	DECLARE @officeHoursTotal int = (select sum( ErrorCount ) from  #TempDestinationTable where  ([hour] >=  7 and [hour] <=  17)  );
	DECLARE @afterHoursTotal int = (select sum( ErrorCount) from #TempDestinationTable where  (([hour] >=  0 and [hour] <=  6) or ([hour] >=  18 and [hour] <=  24)) );
	DECLARE @DailyTotal int = (select sum( ErrorCount ) from #TempDestinationTable );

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
	SET @subject = 'Hourly CIPC BBBEE errors Log message for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') + ' Total: '+ CAST( isnull(@DailyTotal,0) as varchar(100))
	 
	EXEC msdb.dbo.sp_send_dbmail 
	--@from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML';

	DROP TABLE #TempDestinationTable
GO
