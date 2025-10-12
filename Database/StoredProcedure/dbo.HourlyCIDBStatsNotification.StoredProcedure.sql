USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[HourlyCIDBStatsNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	Mphoke Mashabela Updated this stored proc on 01-11-2023
-- Updated Date: 02-11-2023  
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[HourlyCIDBStatsNotification]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
  
	SET NOCOUNT ON;

	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
  
	declare @emailRecipients VARCHAR(500) = 'adolf.mapadimeng@treasury.gov.za;';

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

	--SET @emailRecipients =  'Nokwanda.Ximba@treasury.gov.za;';
	-- SET @emailRecipients =  'adolf.mapadimeng@treasury.gov.za';
 
	--------------------------------------------------------------------------
		DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)
	DECLARE @Stats TABLE(d VARCHAR(100), Total INT, Failed INT ,FailedPerc INT ,Success INT , SuccessPerc INT 
	
	)
	DECLARE @StartDate  date =   cast( DATEADD(DAY, -1,GETDATE()) as date) 
	DECLARE @EndDate  date =  cast ( GETDATE()  as date)     -- '20210101';

		IF OBJECT_ID('tempdb..#MyTempTable2') IS NOT NULL DROP TABLE #MyTempTable2 --Mphoke added this line  of code for a table on 01-11-2023
			Create Table #MyTempTable2 (
					d VARCHAR(100) null
					, Total INT null
					, Failed INT null
					,FailedPerc INT null
					,Success INT null
					, SuccessPerc INT null
          
					);


	;WITH cte AS (

		Select r.Name
		, FORMAT ( RequestDate , 'HH') as 'DateTime'
		, count(*) as 'Count'
		,ISNULL(sum(case when RequestFailed = 1 then 1 end), 0 )  as 'Failed'
		,ISNULL(sum(case when RequestFailed = 0 then 1 end), 0 ) as 'Success'
		from RemoteServiceRequest rsr with ( nolock)
		INNER JOIN RemoteService r with ( nolock) on r.RemoteServiceID = rsr.RemoteServiceID
		where
		r.RemoteServiceID in (9)
		and RequestDate >= @StartDate AND  RequestDate <= @EndDate
		group by r.Name,  FORMAT ( RequestDate , 'HH')
		 
	)
	INSERT INTO #MyTempTable2(d , Total , Failed  ,FailedPerc  ,Success  , SuccessPerc 

	) --Mphoke added this line  of code for a table on 01-11-2023

	


	select [DateTime] , [Count] as 'Total', 
	[Failed], cast(  (([Failed]* 100.00 ) /[Count] ) as decimal(10,3)) as 'Failed %', 
	[Success],cast(  (([Success]* 100.00) /[Count] ) as decimal(10,3)) as 'Success %'
	
 
	
	 from cte 
	order by [DateTime] DESC 
  
 	SET @xml = CAST(( SELECT 
	d AS 'td'
	,'' , Total AS 'td'
	,'' , Failed AS 'td'
	,'' , FailedPerc AS 'td'
	,'' , Success AS 'td'
	,'' , SuccessPerc AS 'td'
	
	
	FROM #MyTempTable2  --Mphoke added this line  of code for a table on 01-11-2023
	 order by d DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
 


	DECLARE @officeHoursTotal int = (select sum( Total ) from #MyTempTable2 where cast(d as int) >=  7 and cast(d as int) <=  17);
	DECLARE @afterHoursTotal int = (select sum( Total) from #MyTempTable2 where (cast(d as int) >=  0 and cast(d as int) <=  6) or (cast(d as int) >=  18 and cast(d as int) <=  24));
	DECLARE @DailyTotal int = (select sum( Total ) from #MyTempTable2 );


	---Im computing the total avarage per hour Mphoke added this line line on 01-11-2023---

		Declare @TotalAvg decimal = (SELECT AVG(Total) AS TotalAvg FROM #MyTempTable2);   --Mphoke added this line line on 01-11-2023
		Declare @FailedAvg decimal = (SELECT AVG(Failed) AS FailedAvg FROM #MyTempTable2); ---Mphoke added this line line on 01-11-2023
		Declare @FailedPercAvg decimal = (SELECT AVG(FailedPerc) AS FailedPercAvg FROM #MyTempTable2); --Mphoke added this line line on 01-11-2023
		Declare @SuccessPercAvg decimal = (SELECT AVG(SuccessPerc) AS SuccessPercAvg FROM #MyTempTable2); --Mphoke added this line line on 01-11-2023
		Declare @SuccessAvg decimal = (SELECT AVG(Success) AS SuccessAvg FROM #MyTempTable2); --Mphoke added this line line on 01-11-2023



	-- The total hour variables end here....


	SET @body ='<html><body> 
 
	<p>
		<b> Office hours Total : '+ CAST( isnull(@officeHoursTotal,0) as varchar(10))  +'<b> <br>
		<b> After hours Total : '+ CAST( isnull(@afterHoursTotal,0) as varchar(10))  +'<b> <br> 
		<b> Total for the day : '+ CAST( isnull(@DailyTotal,0) as varchar(10))  +'<b> <br> 
	</p>

	<table border = 1>  
	<tr>
	<th> Hour </th> 
	<th> Total </th> 
	<th> Failed </th>
	<th> FailedPerc % </th>
	<th> Success </th>
	<th> SuccessPerc % </th>

	<tfoot><tr><th id="total" colspan="1" style="text-align: left;" >Average per hour:</th> 
	<td>'+CAST( isnull(@TotalAvg,0) as varchar(10) )  --Mphoke added this line  of code for a table footer on 01-11-2023
	+'</td>
	<td>'+CAST( isnull(@FailedAvg,0) as varchar(10)) --Mphoke added this line  of code for a table footer on 01-11-2023
	+'</td>
	<td>'+CAST( isnull(@FailedPercAvg,0) as varchar(10)) --Mphoke added this line  of code for a table footer on 01-11-2023
	+'</td>
	<td>'+CAST( isnull(@SuccessAvg,0) as varchar(10)) --Mphoke added this line  of code for a table footer on 01-11-2023
	+'</td>
	<td>'+CAST( isnull(@SuccessPercAvg,0) as varchar(10)) --Mphoke added this line  of code for a table footer on 01-11-2023
	+'</td>
	</tfoot>
	
	</tr>'     
	SET @body = @body + isnull(@xml,'') +'</table> 
	<br><br> 
	</body></html>
	 '

	 --select @body
 --------------------------------------------------------------------------
 
	DECLARE @subject nvarchar(max)
	SET @subject = 'Hourly CIDB Stats for previous day of '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 
	 
	EXEC msdb.dbo.sp_send_dbmail 
	--   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML' ;
GO
