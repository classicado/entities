USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CSDReportStatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Johnty Maake
-- Create date: 22-11-2022
-- Description:	  
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[CSDReportStatsNotification]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
  
	SET NOCOUNT ON;

	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
  
	declare @emailRecipients VARCHAR(500) = 'csd.support@treasury.gov.za'--'adolf.mapadimeng@treasury.gov.za;';
	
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

	--SET @emailRecipients =  'johnty.matome@treasury.gov.za;';
	 --SET @emailRecipients =  johnty.matome@treasury.gov.za;
 
	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)
	DECLARE @Stats TABLE(d VARCHAR(100), Total INT, Failed INT ,FailedPerc INT ,Success INT , SuccessPerc INT 
	 
	)

	DECLARE @StartDate  date =  DATEADD(MONTH, -1, DATEADD(DAY, 1, EOMONTH(GETDATE())));    -- '20210101';
	DECLARE @EndDate  date =  cast ( GETDATE()  as date);    -- '20210101';

	WITH cte AS (

	select cast(l.ExecutionDateTime as date) 'Date'  , count(1) 'Success' , (
    select count(1) 
    from [log] ll with(nolock) 
    where ll.logger LIKE 'CentralSupplierDatabase.Business.SupplierRequest.GetSupplierReportPDF' 
    and ll.Thread ='Error'
    and cast(ll.[Date] as date) = cast(l.ExecutionDateTime as date)

) 'Failed', 0 as 'Failed %'
from [PRODCSDSQLV1\SQL2012].CentralSupplierAudit.dbo.UsageLog l with(nolock) 
--where MONTH(cast(l.ExecutionDateTime as date)) = MONTH(GETDATE()) AND YEAR(cast(l.ExecutionDateTime as date)) = YEAR(GETDATE())
where cast(l.ExecutionDateTime as date) >= @StartDate AND cast(l.ExecutionDateTime as date) <= @EndDate
group by cast(l.ExecutionDateTime as date)
		 
	)
	INSERT INTO @Stats(d , Total , Failed  ,FailedPerc  ,Success  , SuccessPerc 
  
	)
	
	select [Date], (Failed+Success) as 'Total', 
	[Failed], 
	cast(  (([Failed]* 100.00 ) /(Failed+Success) ) as decimal(10,3)) as 'Failed %',
	(Failed+Success) - [Failed] as 'Success',
	cast(  ((((Failed+Success) - [Failed])* 100.00) /(Failed+Success) ) as decimal(10,3)) as 'Success %'

	from cte 
	Order by [Date] DESC
  
 	SET @xml = CAST(( SELECT 
	d AS 'td'
	,'' , Total AS 'td'
	,'' , Failed AS 'td'
	,'' , FailedPerc AS 'td'
	,'' , Success AS 'td'
	,'' , SuccessPerc AS 'td'
	 
	
	FROM @Stats  
	 order by d DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
 
	SET @body ='<html><body> 
	<table border = 1>  
	<tr>
	<th> Date </th> 
	<th> Total </th> 
	<th> Failed </th>
	<th> Failed % </th>
	<th> Success </th>
	<th> Success %</th>
	
 
	
	</tr>'     
	SET @body = @body + isnull(@xml,'') +'</table> 
	<br><br> 
	</body></html>
	 '

	DECLARE @subject nvarchar(max)
	SET @subject = 'CSD Report Stats for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 
	 
	EXEC msdb.dbo.sp_send_dbmail 
    --@from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML' ;
GO
