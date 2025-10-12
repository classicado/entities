USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ReplicationStatsNotification_CSD_OPEN_REQUEST]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE     PROCEDURE [dbo].[ReplicationStatsNotification_CSD_OPEN_REQUEST]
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

	--set @emailRecipients = 'adolf.mapadimeng@treasury.gov.za';
	
	
    DECLARE @xml NVARCHAR(MAX)
    DECLARE @xml2 NVARCHAR(MAX)
    DECLARE @body NVARCHAR(MAX)
    DECLARE @Stats TABLE(t VARCHAR(500), v2 BIGINT, v5 BIGINT ,v1 BIGINT ,v4 BIGINT, v6 BIGINT, bi BIGINT); 

;WITH 
cteV2 AS (
    SELECT sOBJ.name AS [TableName], SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [CSD_OPEN_REQUEST].sys.objects AS sOBJ
    INNER JOIN [CSD_OPEN_REQUEST].sys.dm_db_partition_stats AS sdmvPTNS ON sOBJ.object_id = sdmvPTNS.object_id 
    WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2
      AND sOBJ.is_published = 1
    GROUP BY sOBJ.schema_id, sOBJ.name
),  
cteV1 AS (
    SELECT sOBJ.name AS [TableName], SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV1\SQL2012].[CSD_CLOSED_REQUEST].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV1\SQL2012].[CSD_CLOSED_REQUEST].sys.dm_db_partition_stats AS sdmvPTNS ON sOBJ.object_id = sdmvPTNS.object_id 
    WHERE sOBJ.type = 'U' AND sOBJ.is_ms_shipped = 0x0 AND sdmvPTNS.index_id < 2 
    GROUP BY sOBJ.schema_id, sOBJ.name
) 

INSERT INTO @Stats(t , v2 ,  v1  ) 
SELECT cteV2.[TableName] AS 'Table',
       cteV2.[RowCount] AS 'V2', 
       cteV1.[RowCount] AS 'V1' 
FROM cteV2 
INNER JOIN cteV1 ON cteV1.[TableName] = cteV2.[TableName] 

ORDER BY cteV2.[TableName]

------------ FOR THE differences ----------------------
-------------------------------------------------------
------------ FOR THE differences ----------------------
-------------------------------------------------------
    SET @xml = CAST(( SELECT 
    t AS 'td'
    ,'' , v2 AS 'td'  
    ,'' , cast((CAST(v2 AS bigint) - CAST(v1 AS bigint)) as varchar(50)) AS 'td'  
    
    FROM @Stats  
    WHERE (  v2 <> v1  )   
    ORDER BY t DESC 
    FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

 
    SET @body ='<html><body> 
    <p>
     Differences ='+ cast( (select count(1) from @Stats where   ( v2 <> v1  ) )   AS  VARCHAR(50) ) +'
    </p>
    <table border = 1>  
    <tr>
    <th> Table </th> 
    <th> V2 </th>    
    <th> V1 </th>  
    </tr>'     
    SET @body = @body + isnull(@xml,'') +'</table> 
    <br><br> 
     
     ';

 ------------ FOR THE differences ----------------------
-------------------------------------------------------
    SET @xml2 = CAST(( SELECT 
    t AS 'td'
    ,'' , v2 AS 'td'  
    ,'' , v1 AS 'td'  
    FROM @Stats  
    where   ( v2 = v1  )
    order by t DESC 
    FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

    SET @body = @body + ' 
    <p>
     Same ='+cast( (select count(1) from @Stats where     (  v2 = v1  ))   AS VARCHAR(50))  +'
    </p>
    <table border = 1>  
    <tr>
    <th> Table </th> 
    <th> V2 </th>   
    <th> V1 </th>   
    </tr>'     
    SET @body = @body + isnull(@xml2,'') +'</table> 
    <br><br> 
    </body></html>
    ';

-- Send the email with the statistics report
DECLARE @subject NVARCHAR(MAX)
SET @subject = 'Daily Replication Stats for CSD_OPEN_REQUEST' + FORMAT (DATEADD(day, DATEDIFF(day, 0, GETDATE()), 0), 'dd-MM-yyyy')

EXEC msdb.dbo.sp_send_dbmail 
    @profile_name = 'DBMail', 
    @recipients = @emailRecipients,
    @subject = @subject,
    @body = @body,
    @body_format = 'HTML';
GO
