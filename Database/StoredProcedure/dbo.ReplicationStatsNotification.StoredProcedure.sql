USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ReplicationStatsNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	 
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[ReplicationStatsNotification]
	@email_profile_name varchar (100) = 'CSD Development Mail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
 AS 
  
	SET NOCOUNT ON;

	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
  
	--declare @emailRecipients VARCHAR(500) = 'adolf.mapadimeng@treasury.gov.za;';
	declare @emailRecipients VARCHAR(500) = 'ernel.sithembiso@gmail.com;';

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
		--WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;CSD.Support@treasury.gov.za'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'ernel.sithembiso@gmail.com'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END

	--SET @emailRecipients =  'Nokwanda.Ximba@treasury.gov.za;';
	--SET @emailRecipients =  'adolf.mapadimeng@treasury.gov.za';
	--	SET @emailRecipients =  'ernel.sithembiso@gmail.com';
 
	--------------------------------------------------------------------------

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)
	--DECLARE @Stats TABLE(t VARCHAR(500), v2 VARCHAR(100), v5 VARCHAR(100) ,v1 VARCHAR(100) ,v4 VARCHAR(100),bi VARCHAR(100) );
	DECLARE @Stats TABLE(t VARCHAR(500), v2 BIGINT, v5 BIGINT ,v1 BIGINT ,v4 BIGINT, bi BIGINT);  -- Change all data types to bigint









;WITH 
cteV2 as (
SELECT
       sOBJ.name AS [TableName]
      , SUM(sdmvPTNS.row_count) AS [RowCount]
FROM sys.objects AS sOBJ
INNER JOIN sys.dm_db_partition_stats AS sdmvPTNS  ON sOBJ.object_id = sdmvPTNS.object_id 
WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2
	AND sOBJ.is_published = 1
GROUP BY sOBJ.schema_id ,sOBJ.name

) 
,cteV5 as (
SELECT
       sOBJ.name AS [TableName]
      , SUM(sdmvPTNS.row_count) AS [RowCount]
FROM [PRODCSDSQLV5].[CentralSupplierTranSubscription].sys.objects AS sOBJ
INNER JOIN [PRODCSDSQLV5].[CentralSupplierTranSubscription].sys.dm_db_partition_stats AS sdmvPTNS  ON sOBJ.object_id = sdmvPTNS.object_id 
WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
GROUP BY sOBJ.schema_id ,sOBJ.name 
)
,cteV1 as (
SELECT
       sOBJ.name AS [TableName]
      , SUM(sdmvPTNS.row_count) AS [RowCount]
FROM [PRODCSDSQLV1\SQL2012].[CentralSupplierTranSubscription].sys.objects AS sOBJ
INNER JOIN [PRODCSDSQLV1\SQL2012].[CentralSupplierTranSubscription].sys.dm_db_partition_stats AS sdmvPTNS  ON sOBJ.object_id = sdmvPTNS.object_id 
WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
GROUP BY sOBJ.schema_id ,sOBJ.name 
)
,cteV4 as (
SELECT
       sOBJ.name AS [TableName]
      , SUM(sdmvPTNS.row_count) AS [RowCount]
FROM [PRODCSDSQLV4\SQL2012].[CentralSupplierTranSubscription].sys.objects AS sOBJ
INNER JOIN [PRODCSDSQLV4\SQL2012].[CentralSupplierTranSubscription].sys.dm_db_partition_stats AS sdmvPTNS  ON sOBJ.object_id = sdmvPTNS.object_id 
WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
GROUP BY sOBJ.schema_id ,sOBJ.name 
)
,cteBI as (
SELECT
       sOBJ.name AS [TableName]
      , SUM(sdmvPTNS.row_count) AS [RowCount]
FROM [PRODCSDBISVA\PRODCSDBISVA].[CentralSupplierTranSubscription].sys.objects AS sOBJ
INNER JOIN [PRODCSDBISVA\PRODCSDBISVA].[CentralSupplierTranSubscription].sys.dm_db_partition_stats AS sdmvPTNS  ON sOBJ.object_id = sdmvPTNS.object_id 
WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
GROUP BY sOBJ.schema_id ,sOBJ.name 
)
 
INSERT INTO @Stats(t , v2 , v5  ,v1  ,v4, bi) 

select cteV2.[TableName] as 'Table'
, cteV2.[RowCount] as 'V2'
, cteV5.[RowCount] as 'V5'
, cteV1.[RowCount] as 'V1'
, cteV4.[RowCount] as 'V4'
, cteBI.[RowCount] as 'BI' 
from cteV2
INNER JOIN cteV5 on cteV5.[TableName]  = cteV2.[TableName] 
INNER JOIN cteV4 on cteV4.[TableName]  = cteV2.[TableName]  
INNER JOIN cteV1 on cteV1.[TableName]  = cteV2.[TableName] 
INNER JOIN cteBI on cteBI.[TableName]  = cteV2.[TableName]
 
--where cteV2.[RowCount] <> cteV5.[RowCount]
--OR cteV2.[RowCount] <> cteV1.[RowCount]
--OR cteV2.[RowCount] <> cteV4.[RowCount]
ORDER BY cteV2.[TableName]

  

------------ FOR THE differences ----------------------
-------------------------------------------------------
 	SET @xml = CAST(( SELECT 
	t AS 'td'
	,'' , v2 AS 'td' 
	,'' , cast((CAST(v2 AS bigint) - CAST(v5 AS bigint)) as varchar(50))  AS 'td' 
	,'' , cast((CAST(v2 AS bigint) - CAST(v1 AS bigint)) as varchar(50)) AS 'td' 
	,'' , cast((CAST(v2 AS bigint) - CAST(v4 AS bigint)) as varchar(50)) AS 'td' 
	,'' , cast((CAST(v2 AS bigint) - CAST(bi AS bigint)) as varchar(50)) AS 'td'
	
	FROM @Stats  
	where   t not like 'Request%' and    t not like 'LinkRequest%' and  (v2 <> v5 OR v2 <> v1 OR v2 <> v4 OR v2 <> bi)
	order by t DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
 
	SET @body ='<html><body> 
	<p>
	 Differences ='+ cast( (select count(1) from @Stats where  t not like 'Request%' and    t not like 'LinkRequest%' and  (v2 <> v5 OR v2 <> v1 OR v2 <> v4 OR v2 <> bi) )   AS  VARCHAR(50) ) +'
	</p>
	<table border = 1>  
	<tr>
	<th> Table </th> 
	<th> V2 </th>  
	<th> V5 </th>  
	<th> V1 </th>  
	<th> V4 </th>
	<th> BI </th>
	</tr>'     
	SET @body = @body + isnull(@xml,'') +'</table> 
	<br><br> 
	 
	 ';
 

 ------------ FOR THE differences ----------------------
-------------------------------------------------------
	DECLARE @xml2 NVARCHAR(MAX)
 	SET @xml2 = CAST(( SELECT 
	t AS 'td'
	,'' , v2 AS 'td' 
	,'' , v5 AS 'td' 
	,'' , v1 AS 'td' 
	,'' , v4 AS 'td' 
	,'' , bi AS 'td' 
	FROM @Stats  
	where  t not like 'Request%' and   t not like 'LinkRequest%' and   (v2 = v5 and v2 = v1 and v2 = v4 and v2 = bi)
	 order by t DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
 
	SET @body = @body + ' 
	<p>
	 Same ='+cast( (select count(1) from @Stats where  t not like 'Request%' and   t not like 'LinkRequest%' and   (v2 = v5 and v2 = v1 and v2 = v4 and v2 = bi))   AS VARCHAR(50))  +'
	</p>
	<table border = 1>  
	<tr>
	<th> Table </th> 
	<th> V2 </th>  
	<th> V5 </th>  
	<th> V1 </th>  
	<th> V4 </th>
	<th> BI </th>
	</tr>'     
	SET @body = @body + isnull(@xml2,'') +'</table> 
	<br><br> 
	</body></html>
	 ';


 --print_r(@xml);
 --------------------------------------------------------------------------
 
	DECLARE @subject nvarchar(max)
	SET @subject = 'Daily Replication Stats for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy') 
	 
	EXEC msdb.dbo.sp_send_dbmail 
	--   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML' ;
	
 
GO
