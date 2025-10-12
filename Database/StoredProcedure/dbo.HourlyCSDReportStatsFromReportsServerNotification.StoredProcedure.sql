USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[HourlyCSDReportStatsFromReportsServerNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 10-01-2023.

-- Description:	  
-- =================================================================================================== 
CREATE   PROCEDURE [dbo].[HourlyCSDReportStatsFromReportsServerNotification]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
BEGIN  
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
  
	--SET @emailRecipients =  'adolf.mapadimeng@treasury.gov.za';
  
	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX) 
	  

	 DECLARE @StartDate  date =   cast( DATEADD(DAY, -1,GETDATE()) as date) 
	 DECLARE @EndDate  date =  cast ( GETDATE()  as date)     -- '20210101';
-- =================================================================================================== 
	SET @StartDate   = GETDATE()
	SET @EndDate   =  CAST(DATEADD(DAY, 1, GETDATE()) AS DATE)
    SET @xml =  '<p> Hourly Stats</p>'  
	DECLARE @htmlTable NVARCHAR(MAX) 
	EXEC dbo.[GetHourlyCSDReportStatsFromReportsServerHTML] @StartDate = @StartDate  , @EndDate =  @EndDate  ,@htmlTable = @htmlTable OUTPUT 
	SET @xml = @xml + isnull(@htmlTable,'')     
 -- =================================================================================================== 
 -- =================================================================================================== 
	SET @StartDate   =   GETDATE()
	SET @EndDate   =  CAST(DATEADD(DAY, 1, GETDATE()) AS DATE)
    SET @xml = @xml + '<p> Hourly BreakdownStats</p>'  
	DECLARE @htmlTable2 NVARCHAR(MAX) 
	EXEC dbo.[GetHourlyCSDReportStatsFromReportsServerBreakdownHTML] @StartDate = @StartDate  , @EndDate =  @EndDate  ,@htmlTable = @htmlTable2 OUTPUT  
	SET @xml = @xml + isnull(@htmlTable2,'')     
 -- =================================================================================================== 

	SET @body ='<html><body>  '     
	SET @body = @body + isnull(@xml,'') +'  
	<br><br> 
	</body></html>
	 '
   
	DECLARE @subject nvarchar(max)
	SET @subject = 'Hourly CSD report Stats FromReportsServer '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 
	 
	EXEC msdb.dbo.sp_send_dbmail 
	--   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML' ;
END	
GO
