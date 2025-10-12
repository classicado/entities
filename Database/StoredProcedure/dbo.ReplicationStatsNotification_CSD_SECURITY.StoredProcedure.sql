USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ReplicationStatsNotification_CSD_SECURITY]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE      PROCEDURE [dbo].[ReplicationStatsNotification_CSD_SECURITY]
    @email_profile_name varchar (100) = 'CSD Development Mail',
    @From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
AS 
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED

    declare @emailRecipients VARCHAR(500) = 'ernel.sithembiso@gmail.com;';

    SET @emailRecipients =  
    CASE lower(@@servername)
        WHEN 'devcsdsqlv1\sql2012'    THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
        WHEN 'testcsdsqlv1\sql2012'    THEN 'ernel.sithembiso@gmail.com'
        WHEN 'uatcsdsqlv1\sql2012'    THEN 'CSD.Support@treasury.gov.za'
        WHEN 'prodcsdsqlv1\sql2012'    THEN 'CSD.Support@treasury.gov.za'
        WHEN 'prodcsdsqlv2\sql2012'    THEN 'CSD.Support@treasury.gov.za'
        WHEN 'prodcsdsqlv5'    THEN 'CSD.Support@treasury.gov.za'
    END

   -- set @emailRecipients = 'adolf.mapadimeng@treasury.gov.za';
    
    
    DECLARE @xml NVARCHAR(MAX)
    DECLARE @xml2 NVARCHAR(MAX)
    DECLARE @body NVARCHAR(MAX)
    DECLARE @Stats TABLE(t VARCHAR(500), v2 BIGINT, v5 BIGINT ,v1 BIGINT ,v4 BIGINT, v6 BIGINT, bi BIGINT); 

;WITH 
cteV2 AS (
    SELECT sOBJ.name AS [TableName], SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [CSD_SECURITY].sys.objects AS sOBJ
    INNER JOIN [CSD_SECURITY].sys.dm_db_partition_stats AS sdmvPTNS ON sOBJ.object_id = sdmvPTNS.object_id 
    WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2
      AND sOBJ.is_published = 1
    GROUP BY sOBJ.schema_id, sOBJ.name
), 
cteV5 AS (
    SELECT sOBJ.name AS [TableName], SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV5].[CSD_SECURITY].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV5].[CSD_SECURITY].sys.dm_db_partition_stats AS sdmvPTNS ON sOBJ.object_id = sdmvPTNS.object_id 
    WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
    GROUP BY sOBJ.schema_id, sOBJ.name
), 
cteV1 AS (
    SELECT sOBJ.name AS [TableName], SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV1\SQL2012].[CSD_SECURITY].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV1\SQL2012].[CSD_SECURITY].sys.dm_db_partition_stats AS sdmvPTNS ON sOBJ.object_id = sdmvPTNS.object_id 
    WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
    GROUP BY sOBJ.schema_id, sOBJ.name
), 
cteV4 AS (
    SELECT sOBJ.name AS [TableName], SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV4\SQL2012].[CSD_SECURITY].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV4\SQL2012].[CSD_SECURITY].sys.dm_db_partition_stats AS sdmvPTNS ON sOBJ.object_id = sdmvPTNS.object_id 
    WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
    GROUP BY sOBJ.schema_id, sOBJ.name
), 
cteV6 AS (
    SELECT sOBJ.name AS [TableName], SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV6\PRODCSDSQLV6].[CSD_SECURITY].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV6\PRODCSDSQLV6].[CSD_SECURITY].sys.dm_db_partition_stats AS sdmvPTNS ON sOBJ.object_id = sdmvPTNS.object_id 
    WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
    GROUP BY sOBJ.schema_id, sOBJ.name
), 
cteBI AS (
    SELECT sOBJ.name AS [TableName], SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDBISVA\PRODCSDBISVA].[CSD_SECURITY].sys.objects AS sOBJ
    INNER JOIN [PRODCSDBISVA\PRODCSDBISVA].[CSD_SECURITY].sys.dm_db_partition_stats AS sdmvPTNS ON sOBJ.object_id = sdmvPTNS.object_id 
    WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
    GROUP BY sOBJ.schema_id, sOBJ.name
)

INSERT INTO @Stats(t , v2 , v5  ,v1  ,v4, v6, bi) 
SELECT cteV2.[TableName] AS 'Table',
       cteV2.[RowCount] AS 'V2',
       cteV5.[RowCount] AS 'V5',
       cteV1.[RowCount] AS 'V1',
       cteV4.[RowCount] AS 'V4',
       cteV6.[RowCount] AS 'V6',
       cteBI.[RowCount] AS 'BI' 
FROM cteV2
INNER JOIN cteV5 ON cteV5.[TableName] = cteV2.[TableName]
INNER JOIN cteV4 ON cteV4.[TableName] = cteV2.[TableName]
INNER JOIN cteV1 ON cteV1.[TableName] = cteV2.[TableName]
INNER JOIN cteV6 ON cteV6.[TableName] = cteV2.[TableName]
INNER JOIN cteBI ON cteBI.[TableName] = cteV2.[TableName]

ORDER BY cteV2.[TableName]

------------ FOR THE differences ----------------------
-------------------------------------------------------
------------ FOR THE differences ----------------------
-------------------------------------------------------
    SET @xml = CAST(( SELECT 
    t AS 'td'
    ,'' , v2 AS 'td' 
    ,'' , cast((CAST(v2 AS bigint) - CAST(v5 AS bigint)) as varchar(50))  AS 'td' 
    ,'' , cast((CAST(v2 AS bigint) - CAST(v1 AS bigint)) as varchar(50)) AS 'td' 
    ,'' , cast((CAST(v2 AS bigint) - CAST(v4 AS bigint)) as varchar(50)) AS 'td'
    ,'' , cast((CAST(v2 AS bigint) - CAST(v6 AS bigint)) as varchar(50)) AS 'td'  -- Added V6 column
    ,'' , cast((CAST(v2 AS bigint) - CAST(bi AS bigint)) as varchar(50)) AS 'td'
    
    FROM @Stats  
    WHERE t NOT LIKE 'Request%' AND t NOT LIKE 'LinkRequest%' AND (v2 <> v5 OR v2 <> v1 OR v2 <> v4 OR v2 <> v6 OR v2 <> bi)  -- Added V6 comparison
    ORDER BY t DESC 
    FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

 
    SET @body ='<html><body> 
    <p>
     Differences ='+ cast( (select count(1) from @Stats where  t not like 'Request%' and    t not like 'LinkRequest%' and  (v2 <> v5 OR v2 <> v1 OR v2 <> v4 OR v2 <> v6 OR v2 <> bi) )   AS  VARCHAR(50) ) +'
    </p>
    <table border = 1>  
    <tr>
    <th> Table </th> 
    <th> V2 </th>  
    <th> V5 </th>  
    <th> V1 </th>  
    <th> V4 </th>
    <th> V6 </th>
    <th> BI </th>
    </tr>'     
    SET @body = @body + isnull(@xml,'') +'</table> 
    <br><br> 
     
     ';

 ------------ FOR THE differences ----------------------
-------------------------------------------------------
    SET @xml2 = CAST(( SELECT 
    t AS 'td'
    ,'' , v2 AS 'td' 
    ,'' , v5 AS 'td' 
    ,'' , v1 AS 'td' 
    ,'' , v4 AS 'td' 
    ,'' , v6 AS 'td'
    ,'' , bi AS 'td' 
    FROM @Stats  
    where  t not like 'Request%' and   t not like 'LinkRequest%' and   (v2 = v5 and v2 = v1 and v2 = v4 and v2 = v6 and v2 = bi)
    order by t DESC 
    FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

    SET @body = @body + ' 
    <p>
     Same ='+cast( (select count(1) from @Stats where  t not like 'Request%' and   t not like 'LinkRequest%' and   (v2 = v5 and v2 = v1 and v2 = v4 and v2 = v6  and v2 = bi))   AS VARCHAR(50))  +'
    </p>
    <table border = 1>  
    <tr>
    <th> Table </th> 
    <th> V2 </th>  
    <th> V5 </th>  
    <th> V1 </th>  
    <th> V4 </th>
    <th> V6 </th>
    <th> BI </th>
    </tr>'     
    SET @body = @body + isnull(@xml2,'') +'</table> 
    <br><br> 
    </body></html>
    ';

-- Send the email with the statistics report
DECLARE @subject NVARCHAR(MAX)
SET @subject = 'Daily Replication Stats CSD_SECURITY for ' + FORMAT (DATEADD(day, DATEDIFF(day, 0, GETDATE()), 0), 'dd-MM-yyyy')

EXEC msdb.dbo.sp_send_dbmail 
    @profile_name = 'DBMail', 
    @recipients = @emailRecipients,
    @subject = @subject,
    @body = @body,
    @body_format = 'HTML';
GO
