USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[TaxStatsNotification]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	  
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[TaxStatsNotification]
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
	--SET @emailRecipients =  'adolf.mapadimeng@treasury.gov.za';
 
	--------------------------------------------------------------------------

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)
	DECLARE @Stats TABLE(d VARCHAR(100), Total INT, Failed INT ,FailedPerc INT ,Success INT , SuccessPerc INT 
	
	,CreatedTaxCount  INT 
	,EditedTaxCount  INT 
	,Compliant  INT 
	,NonCompliant  INT 
	)
	DECLARE @StartDate  date =  DATEADD(MONTH, -1, DATEADD(DAY, 1, EOMONTH(GETDATE())));    -- '20210101';

	;WITH cte AS (

		Select 
			 r.Name
			,convert(varchar, RequestDate, 23) as 'DateTime'
			,count(1) as 'Count'
			,ISNULL(sum(case when RequestFailed = 1 then 1 end), 0 )  as 'Failed'
			,ISNULL(sum(case when RequestFailed = 0 then 1 end), 0 ) as 'Success'
			
		from RemoteServiceRequest rsr with ( nolock)
		INNER JOIN RemoteService r with ( nolock) on r.RemoteServiceID = rsr.RemoteServiceID
		where r.RemoteServiceID in (1) 
		and RequestDate >= @StartDate
		group by r.Name,    convert(varchar, RequestDate, 23)
		 
	)

	INSERT INTO @Stats(d , Total , Failed  ,FailedPerc  ,Success  , SuccessPerc 
	,CreatedTaxCount   
	,EditedTaxCount   
	,Compliant   
	,NonCompliant  
	)
	select [DateTime] , [Count] as 'Total', 
	[Failed], cast(  (([Failed]* 100.00 ) /[Count] ) as decimal(10,3)) as 'Failed %', 
	[Success],cast(  (([Success]* 100.00) /[Count] ) as decimal(10,3)) as 'Success %'
	
,
(
select count(1) 
from MasterTax t with(nolock) 
where convert(varchar, t.CreatedDate, 23) = convert(varchar, cte.[DateTime], 23)
) as 'CreatedTaxCount'

,
(
select count(1) 
from MasterTax t with(nolock) 
where convert(varchar, t.EditDate, 23) = convert(varchar, cte.[DateTime], 23)
) as 'EditedTaxCount'

,
(
select count(1) 
from MasterTax t with(nolock) 
where convert(varchar, t.EditDate, 23) = convert(varchar, cte.[DateTime], 23)
and t.IsValidCertificate = 1
)  as 'Compliant'
,
(
select count(1) 
from MasterTax t with(nolock) 
where convert(varchar, t.EditDate, 23) = convert(varchar, cte.[DateTime], 23)
and t.IsValidCertificate = 0
)  as 'NonCompliant'
	
	 from cte  
	order by [DateTime] DESC 
  
 	SET @xml = CAST(( SELECT 
	d AS 'td'
	,'' , Total AS 'td'
	,'' , Failed AS 'td'
	,'' , FailedPerc AS 'td'
	,'' , Success AS 'td'
	,'' , SuccessPerc AS 'td'
	
	,'' , CreatedTaxCount AS 'td'
	,'' , EditedTaxCount AS 'td'
	,'' , Compliant AS 'td'
	,'' , NonCompliant AS 'td'	
	
	FROM @Stats  
	 order by d DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
 
	SET @body ='<html><body> 
	<table border = 1>  
	<tr>
	<th> Date </th> 
	<th> Total </th> 
	<th> Failed </th>
	<th> FailedPerc </th>
	<th> Success </th>
	<th> SuccessPerc </th>
	
	<th> CreatedTaxCount </th>
	<th> EditedTaxCount </th>
	<th> Compliant </th>
	<th> NonCompliant </th>
	
	</tr>'     
	SET @body = @body + isnull(@xml,'') +'</table> 
	<br><br> 
	</body></html>
	 '
 
 --------------------------------------------------------------------------
 
	DECLARE @subject nvarchar(max)
	SET @subject = 'Tax Stats for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy') 
	 
	EXEC msdb.dbo.sp_send_dbmail 
	--   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML' ;
GO
