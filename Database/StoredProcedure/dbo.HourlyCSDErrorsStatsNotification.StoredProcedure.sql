USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[HourlyCSDErrorsStatsNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Sithembiso Chivambo
-- Create date: 15-02-2023
-- Description:	  
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[HourlyCSDErrorsStatsNotification]
@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
  
	SET NOCOUNT ON;

	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
  
	declare @emailRecipients VARCHAR(500) = 'adolf.mapadimeng@treasury.gov.za;';

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END

	--SET @emailRecipients =  'Nokwanda.Ximba@treasury.gov.za;';
	 ---SET @emailRecipients =  'ernel.sithembiso@gmail.com';
 
	--------------------------------------------------------------------------

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)
	DECLARE @Stats TABLE(d VARCHAR(100), Total INT 
	 
	)
	DECLARE @StartDate  date =   cast( DATEADD(DAY, -1,GETDATE()) as date) 
	DECLARE @EndDate  date =  cast ( GETDATE()  as date)

	;WITH cte AS (

	     Select 
		 FORMAT ( l.[Date]  , 'HH') as 'DateTime'
		, count(*) as 'ErrorCount'

		from [log] l  with(nolock) where 
		l.Date >= @StartDate 
		AND  l.Date <= @EndDate
		and l.Thread = 'Error' 
		group by  FORMAT ( l.[Date] , 'HH')    

		 
	)

	INSERT INTO @Stats(d , Total 
  
	)
	select [DateTime] , [ErrorCount] as 'Total'
	
 
	 from cte  
	order by [DateTime] DESC 
  
 	SET @xml = CAST(( SELECT 
	d AS 'td'
	,'' , Total AS 'td'
	 
	
	FROM @Stats  
	 order by d DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

	DECLARE @DailyTotal int = (select sum( Total ) from @Stats );
	DECLARE @officeHoursTotal int = (select sum( Total ) from @Stats where cast(d as int) >=  7 and cast(d as int) <=  17);
	DECLARE @afterHoursTotal int = (select sum( Total) from @Stats where (cast(d as int) >=  0 and cast(d as int) <=  6) or (cast(d as int) >=  18 and cast(d as int) <=  24));
	
 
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
	
 
	
	</tr>'     
	SET @body = @body + isnull(@xml,'') +'</table> 
	<br><br> 
	</body></html>
	 '
 
 --------------------------------------------------------------------------
 
	DECLARE @subject nvarchar(max)
	SET @subject = 'Hourly CSD Error Stats for previous day of '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 
	 
	EXEC msdb.dbo.sp_send_dbmail 
	--@from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML' ;
GO
