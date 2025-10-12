USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[HourlyDetailedCIDBStatsNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Abram Mmako
-- Create date: 23-06-2023
-- Description:	  
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[HourlyDetailedCIDBStatsNotification]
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
	

	  IF OBJECT_ID('tempdb..#MyTempTable') IS NOT NULL DROP TABLE #MyTempTable
	Create Table #MyTempTable (
	RowID int,
    ExceptionMessage varchar(max) null,
    RequestMessage varchar(max) null,
	RemoteServiceID int,
	RequestDate Datetime null,
	ResponseMessage varchar(max) null,

	   unique clustered(RowId)
    );

	
	IF OBJECT_ID('tempdb..#MyTempTable2') IS NOT NULL DROP TABLE #MyTempTable2
	Create Table #MyTempTable2 (
		    Error varchar(max) null
           ,RemoteServiceID int null
           ,ErrorCount int null
           ,SupplierNumber varchar(max) null
           ,[Hour] int null
           ,CreateDate datetime null
           ,EditDate datetime null
           ,Accredation varchar(500) null
           ,RequestMessage varchar(max) null
		   ,RequestDate datetime null
		   ,RequestFailed bit null
  );

      insert into #MyTempTable(RowID,ExceptionMessage, RemoteServiceID,RequestMessage, ResponseMessage)
	  select ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID, count(RequestFailed), r.RemoteServiceID , rsr.RequestMessage, rsr.ResponseMessage
	  from RemoteServiceRequest rsr with ( nolock)
	  INNER JOIN RemoteService r with ( nolock) on r.RemoteServiceID = rsr.RemoteServiceID
	  where r.RemoteServiceID = 9
	  and rsr.RequestFailed = 1
	  and @DateFilter = cast ( RequestDate as date)
	  and @hour = (FORMAT ( RequestDate , 'HH'))
	  group by   r.RemoteServiceID,rsr.RequestMessage, rsr.ResponseMessage

	  insert into #MyTempTable2(
		    Error 
           ,RemoteServiceID 
           ,ErrorCount 
           ,SupplierNumber 
           ,[Hour] 
           ,CreateDate 
           ,EditDate 
           ,Accredation 
           ,RequestMessage 
       )
	  select    
				(case when m.ExceptionMessage = 0 then 'No errors' else 
																(select top 1 ISNULL(a.ResponseMessage,'') + ISNULL(a.ExceptionMessage,'')
																from #MyTempTable a
																where a.RowID = m.RowID
																) 
				end ) as Error,
				 m.RemoteServiceID,
				 m.ExceptionMessage, 
				[dbo].[GetLinkedAccredationSuppliersByAccredationNumber](m.RequestMessage),
				 @hour,
				 GETDATE(),
				 GETDATE(),
				 [dbo].GetLinkedAccredationNumber(m.RequestMessage),
				 m.RequestMessage	
	from #MyTempTable m

		if (select count(*) from #MyTempTable2) > 0
		Begin
			 INSERT INTO [dbo].[RemoteServiceErrorLog]
			   ([Error]
			   ,[RemoteServiceID]
			   ,[ErrorCount]
			   ,[SupplierNumber]
			   ,[Hour]
			   ,[CreateDate]
			   ,[EditDate]
			   ,[AccreditationNumber]
			   ,[RequestMessage]
			   ,[RequestDate])
			select 
				[Error]
			   ,[RemoteServiceID]
			   ,[ErrorCount]
			   ,[SupplierNumber]
			   ,[Hour]
			   ,[CreateDate]
			   ,[EditDate]
			   ,[Accredation]
			   ,[RequestMessage]
			   ,@DateFilter
			from #MyTempTable2
		end
		else
		begin
		  if @hour >=  0
		  Begin
			 INSERT INTO [dbo].[RemoteServiceErrorLog]
			   ([Error]
			   ,[RemoteServiceID]
			   ,[ErrorCount]
			   ,[SupplierNumber]
			   ,[Hour]
			   ,[CreateDate]
			   ,[EditDate]
			   ,[AccreditationNumber]
			   ,[RequestMessage]
			   ,[RequestDate])
			values( 
				'No erros'
			   ,9
			   ,0
			   ,''
			   ,@hour
			   ,GETDATE()
			   ,GETDATE()
			   ,''
			   ,''
			   ,@DateFilter)
			end
		end

  
 	SET @xml = CAST(( SELECT 
	'' ,  [Hour] AS 'td'
	, '' ,  [Error] AS 'td'
	,'' ,   ErrorCount AS 'td'
	,'',  SupplierNumber AS 'td'
	,'' ,  AccreditationNumber AS 'td'
	
	FROM RemoteServiceErrorLog where RequestDate = @DateFilter  order by [Hour] desc
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

  --  select @xml

	--DECLARE @totalErros int = (select sum(ErrorCount) from #MyTempTable2);
	DECLARE @officeHoursTotal int = (select sum( ErrorCount ) from RemoteServiceErrorLog where ([hour] >=  7 and [hour] <=  17) and RequestDate = @DateFilter  );
	DECLARE @afterHoursTotal int = (select sum( ErrorCount) from RemoteServiceErrorLog where (([hour] >=  0 and [hour] <=  6) or ([hour] >=  18 and [hour] <=  24)) and RequestDate = @DateFilter);
	DECLARE @DailyTotal int = (select sum( ErrorCount ) from RemoteServiceErrorLog where RequestDate = @DateFilter );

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
	<th> Accreditation Number </th>
		
	</tr>'     
	SET @body = @body + isnull(@xml,'') + '<tfoot><tr><th id="total" colspan="2" style="text-align: left;" >Grand Total :</th><td>'+ CAST( isnull(@DailyTotal,0) as varchar(100)) +'</td></tr></tfoot>' +'</table> 
	<br><br> 
	</body></html>
	 '
 
 --------------------------------------------------------------------------

	DECLARE @subject nvarchar(max)
	SET @subject = 'Hourly CIDB errors for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') + ' Total: '+ CAST( isnull(@DailyTotal,0) as varchar(100))
	 
	EXEC msdb.dbo.sp_send_dbmail 
	--   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML';
GO
