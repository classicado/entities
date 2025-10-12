USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[TableStatsNotification]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	  
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[TableStatsNotification]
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
	 SET @emailRecipients =  'adolf.mapadimeng@treasury.gov.za';
 
	--------------------------------------------------------------------------

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)
	DECLARE @Stats TABLE(p VARCHAR(500),t VARCHAR(500), v2 VARCHAR(100), v5 VARCHAR(100) ,v1 VARCHAR(100) ,v4 VARCHAR(100) );
 









;WITH 
cteV2 as (
SELECT
 	Pub.[publication] 
       ,sOBJ.name AS [TableName]
      , SUM(a.used_pages) AS [RowCount]
FROM sys.objects AS sOBJ
INNER JOIN sys.dm_db_partition_stats AS sdmvPTNS  ON sOBJ.object_id = sdmvPTNS.object_id 
INNER JOIN sys.partitions p ON sOBJ.object_id = p.OBJECT_ID  
INNER JOIN sys.allocation_units a ON p.partition_id = a.container_id
LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSarticles] Art ON Art.[article] = sOBJ.name
LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSpublications] Pub ON Art.[publication_id] = Pub.[publication_id]

WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2
	AND sOBJ.is_published = 1
GROUP BY Pub.[publication] ,sOBJ.schema_id ,sOBJ.name

) 
,cteV5 as (
SELECT
       Pub.[publication] 
       ,sOBJ.name AS [TableName]
      , SUM(a.used_pages) AS [RowCount]
FROM [PRODCSDSQLV5].[CentralSupplierTranSubscription].sys.objects AS sOBJ
INNER JOIN [PRODCSDSQLV5].[CentralSupplierTranSubscription].sys.dm_db_partition_stats AS sdmvPTNS  ON sOBJ.object_id = sdmvPTNS.object_id 
INNER JOIN [PRODCSDSQLV5].[CentralSupplierTranSubscription].sys.partitions p ON sOBJ.object_id = p.OBJECT_ID  
INNER JOIN [PRODCSDSQLV5].[CentralSupplierTranSubscription].sys.allocation_units a ON p.partition_id = a.container_id
LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSarticles] Art ON Art.[article] = sOBJ.name
LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSpublications] Pub ON Art.[publication_id] = Pub.[publication_id]

WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
GROUP BY Pub.[publication] ,sOBJ.schema_id ,sOBJ.name 
)
,cteV1 as (
SELECT
       Pub.[publication] 
       ,sOBJ.name AS [TableName]
      , SUM(a.used_pages) AS [RowCount]
FROM [PRODCSDSQLV1\SQL2012].[CentralSupplierTranSubscription].sys.objects AS sOBJ
INNER JOIN [PRODCSDSQLV1\SQL2012].[CentralSupplierTranSubscription].sys.dm_db_partition_stats AS sdmvPTNS  ON sOBJ.object_id = sdmvPTNS.object_id 
INNER JOIN [PRODCSDSQLV1\SQL2012].[CentralSupplierTranSubscription].sys.partitions p ON sOBJ.object_id = p.OBJECT_ID  
INNER JOIN [PRODCSDSQLV1\SQL2012].[CentralSupplierTranSubscription].sys.allocation_units a ON p.partition_id = a.container_id
LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSarticles] Art ON Art.[article] = sOBJ.name
LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSpublications] Pub ON Art.[publication_id] = Pub.[publication_id]

WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
GROUP BY Pub.[publication] , sOBJ.schema_id ,sOBJ.name 
)
,cteV4 as (
SELECT
       Pub.[publication] 
       ,sOBJ.name AS [TableName]
      , SUM(a.used_pages) AS [RowCount]
FROM [PRODCSDSQLV4\SQL2012].[CentralSupplierTranSubscription].sys.objects AS sOBJ
INNER JOIN [PRODCSDSQLV4\SQL2012].[CentralSupplierTranSubscription].sys.dm_db_partition_stats AS sdmvPTNS  ON sOBJ.object_id = sdmvPTNS.object_id 
INNER JOIN [PRODCSDSQLV4\SQL2012].[CentralSupplierTranSubscription].sys.partitions p ON sOBJ.object_id = p.OBJECT_ID  
INNER JOIN [PRODCSDSQLV4\SQL2012].[CentralSupplierTranSubscription].sys.allocation_units a ON p.partition_id = a.container_id
LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSarticles] Art ON Art.[article] = sOBJ.name
LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSpublications] Pub ON Art.[publication_id] = Pub.[publication_id]

WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
GROUP BY Pub.[publication] , sOBJ.schema_id ,sOBJ.name 
)
 
INSERT INTO @Stats(p,t , v2 , v5  ,v1  ,v4) 

select 

  cteV2.[publication] as 'Publication'
, cteV2.[TableName] as 'Table'
, cteV2.[RowCount] as 'V2'
, cteV5.[RowCount] as 'V5'
, cteV1.[RowCount] as 'V1'
, cteV4.[RowCount] as 'V4' 
from cteV2
INNER JOIN cteV5 on cteV5.[TableName]  = cteV2.[TableName] 
INNER JOIN cteV4 on cteV4.[TableName]  = cteV2.[TableName]  
INNER JOIN cteV1 on cteV1.[TableName]  = cteV2.[TableName]  

WHERe  cteV2.[publication] <> 'CentralSupplierDBUploads' and cteV2.[publication] <> 'Replication_All_Request_Tables' 

--where cteV2.[RowCount] <> cteV5.[RowCount]
--OR cteV2.[RowCount] <> cteV1.[RowCount]
--OR cteV2.[RowCount] <> cteV4.[RowCount]
ORDER BY cteV2.[TableName]

  

------------ FOR THE differences ----------------------
-------------------------------------------------------
 	SET @xml = CAST(( SELECT 
	p AS 'td'
	,'' , t AS 'td' 
	,'' , v2 AS 'td' 
	,'' , cast((CAST(v2 AS int) - CAST(v5 AS int)) as varchar(50))  AS 'td' 
	,'' , cast((CAST(v2 AS int) - CAST(v1 AS int)) as varchar(50)) AS 'td' 
	,'' , cast((CAST(v2 AS int) - CAST(v4 AS int)) as varchar(50)) AS 'td' 
	
	FROM @Stats  
	where   t not like 'Request%' and    t not like 'LinkRequest%' and  (v2 <> v5 OR v2 <> v1 OR v2 <> v4)
	order by p ASC , t DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
 
	SET @body ='<html><body> 
	<p>
	 Differences ='+ cast( (select count(1) from @Stats where  t not like 'Request%' and    t not like 'LinkRequest%' and  (v2 <> v5 OR v2 <> v1 OR v2 <> v4) )   AS  VARCHAR(50) ) +'
	</p>
	<table border = 1>  
	<tr>
	<th> Publication </th> 
	<th> Table </th> 
	<th> V2 </th>  
	<th> V5 </th>  
	<th> V1 </th>  
	<th> V4 </th>
	
	</tr>'     
	SET @body = @body + isnull(@xml,'') +'</table> 
	<br><br> 
	 
	 ';
 

 ------------ FOR THE differences ----------------------
-------------------------------------------------------
	DECLARE @xml2 NVARCHAR(MAX)
 	SET @xml2 = CAST(( SELECT 
	p AS 'td'
	,'' , t AS 'td' 
	,'' , v2 AS 'td' 
	,'' , v5 AS 'td' 
	,'' , v1 AS 'td' 
	,'' , v4 AS 'td' 
	
	FROM @Stats  
	where  t not like 'Request%' and   t not like 'LinkRequest%' and   (v2 = v5 and v2 = v1 and v2 = v4)
	 order by p ASC ,t DESC 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
 
	SET @body = @body + ' 
	<p>
	 Same ='+cast( (select count(1) from @Stats where  t not like 'Request%' and   t not like 'LinkRequest%' and   (v2 = v5 and v2 = v1 and v2 = v4))   AS VARCHAR(50))  +'
	</p>
	<table border = 1>  
	<tr>
	<th> Publication </th> 
	<th> Table </th> 
	<th> V2 </th>  
	<th> V5 </th>  
	<th> V1 </th>  
	<th> V4 </th>
	
	</tr>'     
	SET @body = @body + isnull(@xml2,'') +'</table> 
	<br><br> 
	</body></html>
	 ';


 --print_r(@xml);
 --------------------------------------------------------------------------
 
	DECLARE @subject nvarchar(max)
	SET @subject = 'Table Stats for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy HH:mm:ss') 
	 
	EXEC msdb.dbo.sp_send_dbmail 
	--   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML' ;
	
 
GO
