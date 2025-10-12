USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ReplicationStatsNotification2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[ReplicationStatsNotification2]
    @email_profile_name    VARCHAR(100) = 'CSD Development Mail',
    @From_email_address    VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    --------------------------------------------------
    -- Determine email recipients (adjust as needed)
    --------------------------------------------------
    DECLARE @emailRecipients VARCHAR(500);
    SET @emailRecipients = 'adolf.mapadimeng@treasury.gov.za';

    ----------------------------------------------------------------------------
    -- 1) List the databases for which we will collect/report replication stats.
    ----------------------------------------------------------------------------
    DECLARE @dbList TABLE (DBName VARCHAR(100));
    INSERT INTO @dbList (DBName)
    VALUES ('CentralSupplierMaster_Prod'),
           ('CSD_RFQ'),
           ('CSD_SECURITY'),
           ('CSD_USER');

    ----------------------------------------------------------------------------
    -- 2) Table variable to hold the consolidated replication stats from all DBs.
    ----------------------------------------------------------------------------
    DECLARE @StatsAll TABLE (
        DBName VARCHAR(100),
        t      VARCHAR(500),  -- Table name
        v2     BIGINT,
        v5     BIGINT,
        v1     BIGINT,
        v4     BIGINT,
        v6     BIGINT,
        bi     BIGINT
    );

    ----------------------------------------------------------------------------
    -- 3) Loop over each database: gather stats (V2, V5, V1, V4, V6, BI).
    ----------------------------------------------------------------------------
    DECLARE @currentDB    VARCHAR(100);
    DECLARE @remoteDBName VARCHAR(100);
    DECLARE @sql          NVARCHAR(MAX);

    DECLARE db_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT DBName FROM @dbList;
    OPEN db_cursor;

    FETCH NEXT FROM db_cursor INTO @currentDB;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        IF @currentDB = 'CentralSupplierMaster_Prod'
            SET @remoteDBName = 'CentralSupplierTranSubscription';
        ELSE
            SET @remoteDBName = @currentDB;

        -- Build the SQL with multiple CTEs (one per server), then a final SELECT.
        SET @sql = N'
;WITH cteV2 AS (
    SELECT sOBJ.name AS TableName, SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [' + @currentDB + N'].sys.objects AS sOBJ
    INNER JOIN [' + @currentDB + N'].sys.dm_db_partition_stats AS sdmvPTNS
        ON sOBJ.object_id = sdmvPTNS.object_id
    WHERE sOBJ.type = ''U''
      AND sOBJ.is_ms_shipped = 0
      AND sdmvPTNS.index_id < 2
      AND sOBJ.is_published = 1
    GROUP BY sOBJ.name
),
cteV5 AS (
    SELECT sOBJ.name AS TableName, SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV5].[' + @remoteDBName + N'].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV5].[' + @remoteDBName + N'].sys.dm_db_partition_stats AS sdmvPTNS
        ON sOBJ.object_id = sdmvPTNS.object_id
    WHERE sOBJ.type = ''U''
      AND sOBJ.is_ms_shipped = 0
      AND sdmvPTNS.index_id < 2
    GROUP BY sOBJ.name
),
cteV1 AS (
    SELECT sOBJ.name AS TableName, SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV1\SQL2012].[' + @remoteDBName + N'].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV1\SQL2012].[' + @remoteDBName + N'].sys.dm_db_partition_stats AS sdmvPTNS
        ON sOBJ.object_id = sdmvPTNS.object_id
    WHERE sOBJ.type = ''U''
      AND sOBJ.is_ms_shipped = 0
      AND sdmvPTNS.index_id < 2
    GROUP BY sOBJ.name
),
cteV4 AS (
    SELECT sOBJ.name AS TableName, SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV4\SQL2012].[' + @remoteDBName + N'].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV4\SQL2012].[' + @remoteDBName + N'].sys.dm_db_partition_stats AS sdmvPTNS
        ON sOBJ.object_id = sdmvPTNS.object_id
    WHERE sOBJ.type = ''U''
      AND sOBJ.is_ms_shipped = 0
      AND sdmvPTNS.index_id < 2
    GROUP BY sOBJ.name
),
cteV6 AS (
    SELECT sOBJ.name AS TableName, SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDSQLV6\PRODCSDSQLV6].[' + @remoteDBName + N'].sys.objects AS sOBJ
    INNER JOIN [PRODCSDSQLV6\PRODCSDSQLV6].[' + @remoteDBName + N'].sys.dm_db_partition_stats AS sdmvPTNS
        ON sOBJ.object_id = sdmvPTNS.object_id
    WHERE sOBJ.type = ''U''
      AND sOBJ.is_ms_shipped = 0
      AND sdmvPTNS.index_id < 2
    GROUP BY sOBJ.name
),
cteBI AS (
    SELECT sOBJ.name AS TableName, SUM(sdmvPTNS.row_count) AS [RowCount]
    FROM [PRODCSDBISVA\PRODCSDBISVA].[' + @remoteDBName + N'].sys.objects AS sOBJ
    INNER JOIN [PRODCSDBISVA\PRODCSDBISVA].[' + @remoteDBName + N'].sys.dm_db_partition_stats AS sdmvPTNS
        ON sOBJ.object_id = sdmvPTNS.object_id
    WHERE sOBJ.type = ''U''
      AND sOBJ.is_ms_shipped = 0
      AND sdmvPTNS.index_id < 2
    GROUP BY sOBJ.name
)
SELECT
    ''' + @currentDB + N''' AS DBName,
    cteV2.TableName AS t,
    cteV2.[RowCount] AS v2,
    cteV5.[RowCount] AS v5,
    cteV1.[RowCount] AS v1,
    cteV4.[RowCount] AS v4,
    cteV6.[RowCount] AS v6,
    cteBI.[RowCount] AS bi
FROM cteV2
JOIN cteV5 ON cteV5.TableName = cteV2.TableName
JOIN cteV1 ON cteV1.TableName = cteV2.TableName
JOIN cteV4 ON cteV4.TableName = cteV2.TableName
JOIN cteV6 ON cteV6.TableName = cteV2.TableName
JOIN cteBI ON cteBI.TableName = cteV2.TableName
ORDER BY cteV2.TableName;';

        -- Insert the results into @StatsAll
        INSERT INTO @StatsAll (DBName, t, v2, v5, v1, v4, v6, bi)
        EXEC sp_executesql @sql;

        FETCH NEXT FROM db_cursor INTO @currentDB;
    END

    CLOSE db_cursor;
    DEALLOCATE db_cursor;

    ----------------------------------------------------------------------------
    -- 4) Build the HTML report from the consolidated stats in @StatsAll
    ----------------------------------------------------------------------------
    DECLARE @body NVARCHAR(MAX) = 
        '<html><head>' +
        '<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />' +
        '</head><body>';

    DECLARE @currentDBReport VARCHAR(100);

    -- We will loop through each DB again, but this time simply to build the HTML
    DECLARE db_report_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT DISTINCT DBName
        FROM @StatsAll
        ORDER BY DBName;

    OPEN db_report_cursor;
    FETCH NEXT FROM db_report_cursor INTO @currentDBReport;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Count how many tables differ in this DB
        DECLARE @diffCount INT;
        SELECT @diffCount = COUNT(*)
        FROM @StatsAll
        WHERE DBName = @currentDBReport
          AND t NOT LIKE 'Request%'      -- (Exclude certain tables if desired)
          AND t NOT LIKE 'LinkRequest%'  -- (Exclude certain tables if desired)
          AND (v2 <> v5 OR v2 <> v1 OR v2 <> v4 OR v2 <> v6 OR v2 <> bi);

        -- Add a heading for this DB
        SET @body += '<h2>Database: ' + @currentDBReport 
                  + ' - Tables with Differences: ' 
                  + CAST(@diffCount AS VARCHAR(10)) + '</h2>';

        -- Start the HTML table
        SET @body += 
            '<table border="1" cellspacing="0" cellpadding="3">' +
              '<tr>' +
                '<th>Table</th>' +
                '<th>V2</th>' +
                '<th>Diff (V2-V5)</th>' +
                '<th>Diff (V2-V1)</th>' +
                '<th>Diff (V2-V4)</th>' +
                '<th>Diff (V2-V6)</th>' +
                '<th>Diff (V2-BI)</th>' +
              '</tr>';

        ---------------------------------------------------------------------------------
        -- Use a simple cursor to build each row. This is more verbose but also simpler.
        ---------------------------------------------------------------------------------
        DECLARE @TableName   VARCHAR(500),
                @v2Val       BIGINT,
                @v5Val       BIGINT,
                @v1Val       BIGINT,
                @v4Val       BIGINT,
                @v6Val       BIGINT,
                @biVal       BIGINT;

        DECLARE row_cursor CURSOR LOCAL FAST_FORWARD FOR
            SELECT t, v2, v5, v1, v4, v6, bi
            FROM @StatsAll
            WHERE DBName = @currentDBReport
              AND t NOT LIKE 'Request%'
              AND t NOT LIKE 'LinkRequest%'
              AND (v2 <> v5 OR v2 <> v1 OR v2 <> v4 OR v2 <> v6 OR v2 <> bi)
            ORDER BY t;  -- Alphabetical by table

        OPEN row_cursor;
        FETCH NEXT FROM row_cursor 
          INTO @TableName, @v2Val, @v5Val, @v1Val, @v4Val, @v6Val, @biVal;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            -- Build the row with string concatenation
            SET @body +=
                '<tr>' +
                  '<td>' + @TableName + '</td>' +
                  '<td>' + CAST(@v2Val AS VARCHAR(20)) + '</td>' +
                  '<td>' + CAST(@v2Val - @v5Val AS VARCHAR(20)) + '</td>' +
                  '<td>' + CAST(@v2Val - @v1Val AS VARCHAR(20)) + '</td>' +
                  '<td>' + CAST(@v2Val - @v4Val AS VARCHAR(20)) + '</td>' +
                  '<td>' + CAST(@v2Val - @v6Val AS VARCHAR(20)) + '</td>' +
                  '<td>' + CAST(@v2Val - @biVal AS VARCHAR(20)) + '</td>' +
                '</tr>';

            FETCH NEXT FROM row_cursor
              INTO @TableName, @v2Val, @v5Val, @v1Val, @v4Val, @v6Val, @biVal;
        END

        CLOSE row_cursor;
        DEALLOCATE row_cursor;

        -- Close the table for this DB
        SET @body += '</table><br><br>';

        FETCH NEXT FROM db_report_cursor INTO @currentDBReport;
    END

    CLOSE db_report_cursor;
    DEALLOCATE db_report_cursor;

    SET @body += '</body></html>';

    ---------------------------------------------------
    -- 5) Send the email with the HTML replication report
    ---------------------------------------------------
    DECLARE @subject NVARCHAR(MAX);
    SET @subject = 'Daily Replication Stats for '
                 + FORMAT(GETDATE(), 'dd-MM-yyyy');

    EXEC msdb.dbo.sp_send_dbmail
         @profile_name = 'DBMail',
         @recipients   = @emailRecipients,
         @subject      = @subject,
         @body         = @body,
         @body_format  = 'HTML';
END
GO
