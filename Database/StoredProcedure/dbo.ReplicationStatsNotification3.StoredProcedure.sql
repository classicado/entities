USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ReplicationStatsNotification3]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[ReplicationStatsNotification3]
    @email_profile_name varchar(100) = 'CSD Development Mail',
    @From_email_address varchar(100) = 'CSD Info <csd.info@csd.gov.za>'
AS 
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    -- Email configuration
    DECLARE @emailRecipients VARCHAR(500) = (
        SELECT CASE LOWER(@@servername)
            WHEN 'devcsdsqlv1\sql2012'     THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za'
            WHEN 'testcsdsqlv1\sql2012'    THEN 'ernel.sithembiso@gmail.com'
            WHEN 'uatcsdsqlv1\sql2012'     THEN 'CSD.Support@treasury.gov.za'
            ELSE 'CSD.Support@treasury.gov.za'
        END
    );

    -- Override for testing if needed
    SET @emailRecipients = 'adolf.mapadimeng@treasury.gov.za';

    -- Create temporary table to store server statistics
    CREATE TABLE #ServerStats (
        DatabaseName VARCHAR(100),
        TableName VARCHAR(500),
        ServerName VARCHAR(50),
        [RowTotal] BIGINT
    );

    -- Define servers to check
    DECLARE @Servers TABLE (
        ServerName VARCHAR(50),
        DatabaseName VARCHAR(100)
    );
    
    INSERT INTO @Servers VALUES 
    ('PRODCSDSQLV2\SQL2012', 'CentralSupplierMaster_Prod'),
    ('PRODCSDSQLV5', 'CentralSupplierTranSubscription'),
    ('PRODCSDSQLV1\SQL2012', 'CentralSupplierTranSubscription'),
    ('PRODCSDSQLV4\SQL2012', 'CentralSupplierTranSubscription'),
    ('PRODCSDSQLV6\PRODCSDSQLV6', 'CentralSupplierTranSubscription'),
    ('PRODCSDBISVA\PRODCSDBISVA', 'CentralSupplierTranSubscription');

    -- Collect statistics from each server
    DECLARE @sql NVARCHAR(MAX);
    DECLARE @ServerName VARCHAR(50), @DatabaseName VARCHAR(100);
    
    DECLARE ServerCursor CURSOR FOR SELECT ServerName, DatabaseName FROM @Servers;
    OPEN ServerCursor;
    FETCH NEXT FROM ServerCursor INTO @ServerName, @DatabaseName;
    
    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @sql = N'
        INSERT INTO #ServerStats (DatabaseName, TableName, ServerName, [RowTotal])
        SELECT 
            ''' + @DatabaseName + ''' AS DatabaseName,
            sOBJ.name AS TableName,
            ''' + @ServerName + ''' AS ServerName,
            SUM(sdmvPTNS.row_count) AS [RowTotal]
        FROM ' + CASE WHEN @ServerName = 'PRODCSDSQLV2\SQL2012' 
                     THEN @DatabaseName 
                     ELSE '[' + @ServerName + '].[' + @DatabaseName + ']' 
                END + '.sys.objects AS sOBJ
        INNER JOIN ' + CASE WHEN @ServerName = 'PRODCSDSQLV2\SQL2012' 
                          THEN @DatabaseName 
                          ELSE '[' + @ServerName + '].[' + @DatabaseName + ']' 
                     END + '.sys.dm_db_partition_stats AS sdmvPTNS 
            ON sOBJ.object_id = sdmvPTNS.object_id 
        WHERE sOBJ.type = ''U'' 
            AND sOBJ.is_ms_shipped = 0x0 
            AND sdmvPTNS.index_id < 2
            ' + CASE WHEN @ServerName = 'PRODCSDSQLV2\SQL2012' 
                    THEN 'AND sOBJ.is_published = 1' 
                    ELSE '' 
               END + '
        GROUP BY sOBJ.schema_id, sOBJ.name;';
        
        EXEC sp_executesql @sql;
        FETCH NEXT FROM ServerCursor INTO @ServerName, @DatabaseName;
    END
    
    CLOSE ServerCursor;
    DEALLOCATE ServerCursor;

    -- Generate HTML report
    DECLARE @body NVARCHAR(MAX);
    DECLARE @differences INT;
    DECLARE @matching INT;

    -- Calculate differences and matching counts
    SELECT @differences = COUNT(DISTINCT t.TableName)
    FROM (
        SELECT TableName
        FROM #ServerStats
        GROUP BY TableName
        HAVING MIN(RowTotal) != MAX(RowTotal)
    ) t;

    SELECT @matching = COUNT(DISTINCT t.TableName)
    FROM (
        SELECT TableName
        FROM #ServerStats
        GROUP BY TableName
        HAVING MIN(RowTotal) = MAX(RowTotal)
    ) t;

    -- Generate HTML
    SET @body = N'<html><body>
    <p>Differences = ' + CAST(@differences AS VARCHAR(10)) + '</p>
    <table border="1">
    <tr><th>Database</th><th>Table</th><th>V2</th><th>V5</th><th>V1</th><th>V4</th><th>V6</th><th>BI</th></tr>';

    -- Add differences
    WITH PivotedData AS (
        SELECT 
            p.DatabaseName,
            p.TableName,
            p.[PRODCSDSQLV2\SQL2012] as V2,
            p.[PRODCSDSQLV5] as V5,
            p.[PRODCSDSQLV1\SQL2012] as V1,
            p.[PRODCSDSQLV4\SQL2012] as V4,
            p.[PRODCSDSQLV6\PRODCSDSQLV6] as V6,
            p.[PRODCSDBISVA\PRODCSDBISVA] as BI
        FROM (
            SELECT DatabaseName, TableName, ServerName, RowTotal
            FROM #ServerStats
        ) src
        PIVOT (
            MAX(RowTotal)
            FOR ServerName IN (
                [PRODCSDSQLV2\SQL2012],
                [PRODCSDSQLV5],
                [PRODCSDSQLV1\SQL2012],
                [PRODCSDSQLV4\SQL2012],
                [PRODCSDSQLV6\PRODCSDSQLV6],
                [PRODCSDBISVA\PRODCSDBISVA]
            )
        ) p
    )
    SELECT @body = @body + 
        STUFF((
            SELECT 
                '<tr><td>' + DatabaseName + '</td><td>' + TableName + '</td><td>' + 
                CAST(V2 AS VARCHAR) + '</td><td>' + 
                CAST(V5 AS VARCHAR) + '</td><td>' + 
                CAST(V1 AS VARCHAR) + '</td><td>' + 
                CAST(V4 AS VARCHAR) + '</td><td>' + 
                CAST(V6 AS VARCHAR) + '</td><td>' + 
                CAST(BI AS VARCHAR) + '</td></tr>'
            FROM PivotedData
            WHERE V2 != V5 OR V2 != V1 OR V2 != V4 OR V2 != V6 OR V2 != BI
            FOR XML PATH(''), TYPE
        ).value('.', 'NVARCHAR(MAX)'), 1, 0, '');

    SET @body = @body + '</table>
    <p>Matching = ' + CAST(@matching AS VARCHAR(10)) + '</p>
    </body></html>';

    -- Send email
    DECLARE @subject NVARCHAR(MAX) = 'Daily Replication Stats for ' + 
        FORMAT(DATEADD(day, DATEDIFF(day, 0, GETDATE()), 0), 'dd-MM-yyyy');

    EXEC msdb.dbo.sp_send_dbmail 
        @profile_name = 'DBMail',
        @recipients = @emailRecipients,
        @subject = @subject,
        @body = @body,
        @body_format = 'HTML';

    -- Cleanup
    DROP TABLE #ServerStats;
END
GO
