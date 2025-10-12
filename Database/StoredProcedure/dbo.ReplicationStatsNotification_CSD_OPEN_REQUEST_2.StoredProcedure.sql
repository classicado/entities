USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ReplicationStatsNotification_CSD_OPEN_REQUEST_2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[ReplicationStatsNotification_CSD_OPEN_REQUEST_2]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address  VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS 
SET NOCOUNT ON;
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

DECLARE @emailRecipients VARCHAR(500);

SET @emailRecipients =  
    CASE LOWER(@@servername)
        WHEN 'devcsdsqlv1\sql2012'    THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
        WHEN 'testcsdsqlv1\sql2012'    THEN 'ernel.sithembiso@gmail.com'
        WHEN 'uatcsdsqlv1\sql2012'    THEN 'CSD.Support@treasury.gov.za'
        WHEN 'prodcsdsqlv1\sql2012'    THEN 'CSD.Support@treasury.gov.za'
        WHEN 'prodcsdsqlv2\sql2012'    THEN 'CSD.Support@treasury.gov.za'
        WHEN 'prodcsdsqlv5'    THEN 'CSD.Support@treasury.gov.za'
    END;

DECLARE @xml NVARCHAR(MAX);
DECLARE @xml2 NVARCHAR(MAX);
DECLARE @body NVARCHAR(MAX);

-- Table to store replication statistics
DECLARE @Stats TABLE (
    t VARCHAR(500), 
    replication_profile VARCHAR(100), 
    v2 BIGINT, 
    v1 BIGINT
); 

;WITH 
cteV2 AS (
    SELECT 
        Pub.[publication] AS [ReplicationProfile], 
        sOBJ.name AS [TableName], 
        SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [CSD_OPEN_REQUEST].sys.objects AS sOBJ
    INNER JOIN [CSD_OPEN_REQUEST].sys.dm_db_partition_stats AS sdmvPTNS 
        ON sOBJ.object_id = sdmvPTNS.object_id 
    LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSarticles] Art 
        ON Art.[article] = sOBJ.name
    LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSpublications] Pub 
        ON Art.[publication_id] = Pub.[publication_id]
    WHERE sOBJ.type = 'U' 
        AND sOBJ.is_ms_shipped = 0x0 
        AND sdmvPTNS.index_id < 2
    GROUP BY Pub.[publication], sOBJ.schema_id, sOBJ.name
),  
cteV1 AS (
    SELECT 
        Pub.[publication] AS [ReplicationProfile], 
        sOBJ.name AS [TableName], 
        SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV1\SQL2012].[CSD_CLOSED_REQUEST].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV1\SQL2012].[CSD_CLOSED_REQUEST].sys.dm_db_partition_stats AS sdmvPTNS 
        ON sOBJ.object_id = sdmvPTNS.object_id 
    LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSarticles] Art 
        ON Art.[article] = sOBJ.name
    LEFT JOIN [PRODCSDSQLV3\SQL2012].[distribution].[dbo].[MSpublications] Pub 
        ON Art.[publication_id] = Pub.[publication_id]
    WHERE sOBJ.type = 'U' 
        AND sOBJ.is_ms_shipped = 0x0 
        AND sdmvPTNS.index_id < 2 
    GROUP BY Pub.[publication], sOBJ.schema_id, sOBJ.name
) 

INSERT INTO @Stats (t, replication_profile, v2, v1) 
SELECT 
    cteV2.[TableName] AS 'Table',
    ISNULL(cteV2.[ReplicationProfile], 'Not Replicated') AS 'ReplicationProfile',
    cteV2.[RowCount] AS 'V2', 
    cteV1.[RowCount] AS 'V1' 
FROM cteV2 
INNER JOIN cteV1 ON cteV1.[TableName] = cteV2.[TableName] 
ORDER BY cteV2.[TableName];

-------------------------------------------------------
-- Generate Differences Report
-------------------------------------------------------
SET @xml = CAST(( 
    SELECT 
        replication_profile AS 'td',
        '' , t AS 'td',
        '' , v2 AS 'td',  
        '' , CAST((CAST(v2 AS bigint) - CAST(v1 AS bigint)) AS VARCHAR(50)) AS 'td'  
    FROM @Stats  
    WHERE (v2 <> v1)   
    ORDER BY t DESC 
    FOR XML PATH('tr'), ELEMENTS 
) AS NVARCHAR(MAX));

SET @body ='<html><body> 
<p>
 Differences =' + CAST((SELECT COUNT(1) FROM @Stats WHERE (v2 <> v1)) AS VARCHAR(50)) + '
</p>
<table border = 1>  
<tr>
<th> Replication Profile </th>
<th> Table </th> 
<th> V2 </th>    
<th> Difference (V2 - V1) </th>  
</tr>';     
SET @body = @body + ISNULL(@xml,'') +'</table> 
<br><br>';

-------------------------------------------------------
-- Generate Same Data Report
-------------------------------------------------------
SET @xml2 = CAST(( 
    SELECT 
        t AS 'td',
        '' , replication_profile AS 'td',
        '' , v2 AS 'td',  
        '' , v1 AS 'td'  
    FROM @Stats  
    WHERE (v2 = v1)
    ORDER BY replication_profile DESC 
    FOR XML PATH('tr'), ELEMENTS 
) AS NVARCHAR(MAX));

SET @body = @body + ' 
<p>
 Same =' + CAST((SELECT COUNT(1) FROM @Stats WHERE (v2 = v1)) AS VARCHAR(50)) + '
</p>
<table border = 1>  
<tr>
<th> Replication Profile </th>
<th> Table </th> 
<th> V2 </th>   
<th> V1 </th>   
</tr>';     
SET @body = @body + ISNULL(@xml2,'') +'</table> 
<br><br> 
</body></html>';

-------------------------------------------------------
-- Send the email with the statistics report
-------------------------------------------------------
DECLARE @subject NVARCHAR(MAX);
SET @subject = 'Daily Replication Stats for CSD_OPEN_REQUEST 2 ' + FORMAT (DATEADD(day, DATEDIFF(day, 0, GETDATE()), 0), 'dd-MM-yyyy');

EXEC msdb.dbo.sp_send_dbmail 
    @profile_name = 'DBMail', 
    @recipients = @emailRecipients,
    @subject = @subject,
    @body = @body,
    @body_format = 'HTML';
GO
