USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ReplicationStatsNotification4]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create   PROCEDURE [dbo].[ReplicationStatsNotification4]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address  VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    -----------------------------------------------
    -- Determine email recipients (you can adjust as needed)
    -----------------------------------------------
    DECLARE @emailRecipients VARCHAR(500);
    SET @emailRecipients = 'adolf.mapadimeng@treasury.gov.za';

    ---------------------------------------------------------------------------------
    -- List the databases for which we will report replication statistics.
    -- Note: For the main database (CentralSupplierMaster_Prod) the remote DB is 
    -- named CentralSupplierTranSubscription. For all other extracted databases, 
    -- the remote name matches the local name.
    ---------------------------------------------------------------------------------
    DECLARE @dbList TABLE (DBName VARCHAR(100));
    INSERT INTO @dbList (DBName)
    VALUES ('CentralSupplierMaster_Prod'),
           ('CSD_RFQ'),
           ('CSD_SECURITY'),
           ('CSD_USER'),
           ('CSD_USERINBOX');

    --------------------------------------------------------------------------------
    -- Table variable to hold the consolidated replication stats from all databases.
    --------------------------------------------------------------------------------
    DECLARE @StatsAll TABLE (
        DBName VARCHAR(100),
        t      VARCHAR(500),
        v2     BIGINT,
        v5     BIGINT,
        v1     BIGINT,
        v4     BIGINT,
        v6     BIGINT,
        bi     BIGINT
    );

    --------------------------------------------------------------------------------
    -- Loop over each database in the list and build dynamic SQL for the replication stats.
    --------------------------------------------------------------------------------
    DECLARE @currentDB VARCHAR(100);
    DECLARE @remoteDBName VARCHAR(100);  -- for remote servers, the name to use
    DECLARE @sql NVARCHAR(MAX);

    DECLARE db_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT DBName FROM @dbList;
    OPEN db_cursor;
    FETCH NEXT FROM db_cursor INTO @currentDB;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- If processing the main database, change the remote DB name.
        IF @currentDB = 'CentralSupplierMaster_Prod'
            SET @remoteDBName = 'CentralSupplierTranSubscription';
        ELSE
            SET @remoteDBName = @currentDB;

        -- Build dynamic SQL that retrieves row counts from each server.
        -- V2 is from the main server (using the current database name).
        -- Remote servers (V5, V1, V4, V6, BI) use the appropriate server name with the 
        -- remote database name (which for the main database is CentralSupplierTranSubscription).
        SET @sql = N'
        ;WITH 
        cteV2 AS (
            SELECT sOBJ.name AS TableName, 
                   SUM(sdmvPTNS.row_count) AS RowCount
            FROM [' + @currentDB + '].sys.objects AS sOBJ
            INNER JOIN [' + @currentDB + '].sys.dm_db_partition_stats AS sdmvPTNS 
                ON sOBJ.object_id = sdmvPTNS.object_id 
            WHERE sOBJ.type = ''U'' 
              AND sOBJ.is_ms_shipped = 0x0 
              AND sdmvPTNS.index_id < 2
              AND sOBJ.is_published = 1
            GROUP BY sOBJ.schema_id, sOBJ.name
        ), 
        cteV5 AS (
            SELECT sOBJ.name AS TableName, 
                   SUM(sdmvPTNS.row_count) AS RowCount
            FROM [PRODCSDSQLV5].[' + @remoteDBName + '].sys.objects AS sOBJ
            INNER JOIN [PRODCSDSQLV5].[' + @remoteDBName + '].sys.dm_db_partition_stats AS sdmvPTNS 
                ON sOBJ.object_id = sdmvPTNS.object_id 
            WHERE sOBJ.type = ''U'' 
              AND sOBJ.is_ms_shipped = 0x0 
              AND sdmvPTNS.index_id < 2
            GROUP BY sOBJ.schema_id, sOBJ.name
        ), 
        cteV1 AS (
            SELECT sOBJ.name AS TableName, 
                   SUM(sdmvPTNS.row_count) AS RowCount
            FROM [PRODCSDSQLV1\SQL2012].[' + @remoteDBName + '].sys.objects AS sOBJ
            INNER JOIN [PRODCSDSQLV1\SQL2012].[' + @remoteDBName + '].sys.dm_db_partition_stats AS sdmvPTNS 
                ON sOBJ.object_id = sdmvPTNS.object_id 
            WHERE sOBJ.type = ''U'' 
              AND sOBJ.is_ms_shipped = 0x0 
              AND sdmvPTNS.index_id < 2
            GROUP BY sOBJ.schema_id, sOBJ.name
        ), 
        cteV4 AS (
            SELECT sOBJ.name AS TableName, 
                   SUM(sdmvPTNS.row_count) AS RowCount
            FROM [PRODCSDSQLV4\SQL2012].[' + @remoteDBName + '].sys.objects AS sOBJ
            INNER JOIN [PRODCSDSQLV4\SQL2012].[' + @remoteDBName + '].sys.dm_db_partition_stats AS sdmvPTNS 
                ON sOBJ.object_id = sdmvPTNS.object_id 
            WHERE sOBJ.type = ''U'' 
              AND sOBJ.is_ms_shipped = 0x0 
              AND sdmvPTNS.index_id < 2
            GROUP BY sOBJ.schema_id, sOBJ.name
        ), 
        cteV6 AS (
            SELECT sOBJ.name AS TableName, 
                   SUM(sdmvPTNS.row_count) AS RowCount
            FROM [PRODCSDSQLV6\PRODCSDSQLV6].[' + @remoteDBName + '].sys.objects AS sOBJ
            INNER JOIN [PRODCSDSQLV6\PRODCSDSQLV6].[' + @remoteDBName + '].sys.dm_db_partition_stats AS sdmvPTNS 
                ON sOBJ.object_id = sdmvPTNS.object_id 
            WHERE sOBJ.type = ''U'' 
              AND sOBJ.is_ms_shipped = 0x0 
              AND sdmvPTNS.index_id < 2
            GROUP BY sOBJ.schema_id, sOBJ.name
        ), 
        cteBI AS (
            SELECT sOBJ.name AS TableName, 
                   SUM(sdmvPTNS.row_count) AS RowCount
            FROM [PRODCSDBISVA\PRODCSDBISVA].[' + @remoteDBName + '].sys.objects AS sOBJ
            INNER JOIN [PRODCSDBISVA\PRODCSDBISVA].[' + @remoteDBName + '].sys.dm_db_partition_stats AS sdmvPTNS 
                ON sOBJ.object_id = sdmvPTNS.object_id 
            WHERE sOBJ.type = ''U'' 
              AND sOBJ.is_ms_shipped = 0x0 
              AND sdmvPTNS.index_id < 2
            GROUP BY sOBJ.schema_id, sOBJ.name
        )
        
        SELECT 
            ''' + @currentDB + ''' AS DBName, 
            cteV2.TableName AS t, 
            cteV2.RowCount AS V2, 
            cteV5.RowCount AS V5, 
            cteV1.RowCount AS V1, 
            cteV4.RowCount AS V4, 
            cteV6.RowCount AS V6, 
            cteBI.RowCount AS BI
        FROM cteV2
        INNER JOIN cteV5 ON cteV5.TableName = cteV2.TableName
        INNER JOIN cteV1 ON cteV1.TableName = cteV2.TableName
        INNER JOIN cteV4 ON cteV4.TableName = cteV2.TableName
        INNER JOIN cteV6 ON cteV6.TableName = cteV2.TableName
        INNER JOIN cteBI ON cteBI.TableName = cteV2.TableName
        ORDER BY cteV2.TableName;
        ';

        -- Insert the result of this dynamic query into our combined stats table.
        INSERT INTO @StatsAll (DBName, t, v2, v5, v1, v4, v6, bi)
        EXEC sp_executesql @sql;

        FETCH NEXT FROM db_cursor INTO @currentDB;
    END
    CLOSE db_cursor;
    DEALLOCATE db_cursor;

    ------------------------------------------------------------------------------------
    -- Build the HTML report.
    -- For each database we show a header with the database name and the count of tables 
    -- (excluding names beginning with 'Request' or 'LinkRequest') where the row counts differ.
    ------------------------------------------------------------------------------------
    DECLARE @body NVARCHAR(MAX) = '<html><body>';
    
    DECLARE @currentDBReport VARCHAR(100);
    DECLARE db_report_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT DISTINCT DBName FROM @StatsAll;
    OPEN db_report_cursor;
    FETCH NEXT FROM db_report_cursor INTO @currentDBReport;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        DECLARE @diffCount INT;
        SELECT @diffCount = COUNT(*) 
        FROM @StatsAll 
        WHERE DBName = @currentDBReport
          AND t NOT LIKE 'Request%' 
          AND t NOT LIKE 'LinkRequest%'
          AND (v2 <> v5 OR v2 <> v1 OR v2 <> v4 OR v2 <> v6 OR v2 <> bi);

        SET @body = @body + '<h2>Database: ' + @currentDBReport 
                  + ' - Tables with Differences: ' + CAST(@diffCount AS VARCHAR(10)) + '</h2>';
        
        DECLARE @xml NVARCHAR(MAX);
        SET @xml = CAST((
            SELECT 
                t AS 'td',
                '' AS 'emptyString',
                v2 AS 'td',
                '' AS 'emptyString',
                CAST((v2 - v5) AS VARCHAR(50)) AS 'td',
                '' AS 'emptyString',
                CAST((v2 - v1) AS VARCHAR(50)) AS 'td',
                '' AS 'emptyString',
                CAST((v2 - v4) AS VARCHAR(50)) AS 'td',
                '' AS 'emptyString',
                CAST((v2 - v6) AS VARCHAR(50)) AS 'td',
                '' AS 'emptyString',
                CAST((v2 - bi) AS VARCHAR(50)) AS 'td'
            FROM @StatsAll
            WHERE DBName = @currentDBReport
              AND t NOT LIKE 'Request%' 
              AND t NOT LIKE 'LinkRequest%' 
              AND (v2 <> v5 OR v2 <> v1 OR v2 <> v4 OR v2 <> v6 OR v2 <> bi)
            ORDER BY t DESC
            FOR XML PATH('tr'), ELEMENTS 
        ) AS NVARCHAR(MAX));

        SET @body = @body + '
        <table border="1" cellspacing="0" cellpadding="3">
            <tr>
                <th>Table</th>
                <th>V2</th>
                <th>Diff (V2-V5)</th>
                <th>Diff (V2-V1)</th>
                <th>Diff (V2-V4)</th>
                <th>Diff (V2-V6)</th>
                <th>Diff (V2-BI)</th>
            </tr>' + ISNULL(@xml, '') + '</table><br><br>';
        
        FETCH NEXT FROM db_report_cursor INTO @currentDBReport;
    END
    CLOSE db_report_cursor;
    DEALLOCATE db_report_cursor;
    
    SET @body = @body + '</body></html>';

    ----------------------------------------------------
    -- Send the email with the HTML replication report.
    ----------------------------------------------------
    DECLARE @subject NVARCHAR(MAX);
    SET @subject = 'Daily Replication Stats for ' + 
                   FORMAT(DATEADD(day, DATEDIFF(day, 0, GETDATE()), 0), 'dd-MM-yyyy');

    EXEC msdb.dbo.sp_send_dbmail 
         @profile_name = 'DBMail', 
         @recipients = @emailRecipients,
         @subject = @subject,
         @body = @body,
         @body_format = 'HTML';
END
GO
