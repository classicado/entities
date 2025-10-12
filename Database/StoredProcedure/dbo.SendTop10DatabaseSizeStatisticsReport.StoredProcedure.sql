USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SendTop10DatabaseSizeStatisticsReport]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[SendTop10DatabaseSizeStatisticsReport]
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @tableHTML NVARCHAR(MAX);
    DECLARE @databaseHTML NVARCHAR(MAX) = '';
    DECLARE @currentDB NVARCHAR(128);
    DECLARE @sql NVARCHAR(MAX);
    
    -- Style block
    DECLARE @styleBlock NVARCHAR(MAX) = N'
    <style>
        table { border-collapse: collapse; font-family: Segoe UI, Arial, sans-serif; margin-bottom: 30px; width: 100%; }
        th, td { padding: 8px; text-align: left; border: 1px solid #ddd; }
        th { background-color: #333; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .heading { font-size: 24px; color: #0078d4; margin-bottom: 20px; }
        .database-heading { font-size: 20px; color: #333; margin: 20px 0; background-color: #e6e6e6; padding: 10px; }
        .subheading { font-size: 16px; color: #666; margin: 10px 0; }
    </style>';

    -- Create temp table to store results
    CREATE TABLE #DatabaseStats (
        DatabaseName NVARCHAR(128),
        TableHTML NVARCHAR(MAX)
    );

    -- Cursor to process each database
    DECLARE db_cursor CURSOR FOR 
    SELECT name 
    FROM sys.databases 
    WHERE state_desc = 'ONLINE' 
    AND database_id > 4 -- Excluding system databases
    ORDER BY name;

    OPEN db_cursor;
    FETCH NEXT FROM db_cursor INTO @currentDB;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @sql = N'
        SELECT @HTMLOutput = (
            SELECT TOP 10
                td = SchemaName,
                '''',
                td = TableName,
                '''',
                td = FORMAT(RowCounts, ''#,##0''),
                '''',
                td = FORMAT(RowsCountInMillions, ''#,##0.00''),
                '''',
                td = FORMAT(TotalSizeMB, ''#,##0.00''),
                '''',
                td = FORMAT(TotalSizeGB, ''#,##0.00''),
                '''',
                td = FORMAT(UsedSizeMB, ''#,##0.00''),
                '''',
                td = FORMAT(UsedSizeGB, ''#,##0.00''),
                '''',
                td = FORMAT(UnusedSizeMB, ''#,##0.00''),
                '''',
                td = FORMAT(UnusedSizeGB, ''#,##0.00'')
            FROM (
                SELECT 
                    s.Name AS SchemaName,
                    t.NAME AS TableName,
                    p.rows AS RowCounts,
                    CAST(p.rows / 1000000.0 AS DECIMAL(18,2)) AS RowsCountInMillions,
                    CAST(SUM(a.total_pages) * 8 / 1024.0 AS DECIMAL(18,2)) AS TotalSizeMB,
                    CAST(SUM(a.total_pages) * 8 / 1024.0 / 1024.0 AS DECIMAL(18,2)) AS TotalSizeGB,
                    CAST(SUM(a.used_pages) * 8 / 1024.0 AS DECIMAL(18,2)) AS UsedSizeMB,
                    CAST(SUM(a.used_pages) * 8 / 1024.0 / 1024.0 AS DECIMAL(18,2)) AS UsedSizeGB,
                    CAST((SUM(a.total_pages) - SUM(a.used_pages)) * 8 / 1024.0 AS DECIMAL(18,2)) AS UnusedSizeMB,
                    CAST((SUM(a.total_pages) - SUM(a.used_pages)) * 8 / 1024.0 / 1024.0 AS DECIMAL(18,2)) AS UnusedSizeGB
                FROM [' + @currentDB + '].sys.tables t
                INNER JOIN [' + @currentDB + '].sys.indexes i ON t.OBJECT_ID = i.object_id
                INNER JOIN [' + @currentDB + '].sys.partitions p ON i.object_id = p.OBJECT_ID AND i.index_id = p.index_id
                INNER JOIN [' + @currentDB + '].sys.allocation_units a ON p.partition_id = a.container_id
                INNER JOIN [' + @currentDB + '].sys.schemas s ON t.schema_id = s.schema_id
                WHERE t.is_ms_shipped = 0 AND i.OBJECT_ID > 255
                GROUP BY t.Name, s.Name, p.Rows
            ) AS Stats
            ORDER BY TotalSizeMB DESC
            FOR XML PATH(''tr''), ELEMENTS
        )';

        DECLARE @tableResult NVARCHAR(MAX);
        
        -- Execute the dynamic SQL for each database
        EXEC sp_executesql 
            @sql, 
            N'@HTMLOutput NVARCHAR(MAX) OUTPUT',
            @HTMLOutput = @tableResult OUTPUT;

        -- Only include databases that have tables with results
        IF @tableResult IS NOT NULL AND LEN(@tableResult) > 0
        BEGIN
            SET @tableResult = N'
            <div class="database-heading">' + @currentDB + N' Database</div>
            <div class="subheading">Top 10 Largest Tables</div>
            <table>
                <tr>
                    <th>Schema</th>
                    <th>Table Name</th>
                    <th>Row Count</th>
                    <th>Rows (Millions)</th>
                    <th>Total Size (MB)</th>
                    <th>Total Size (GB)</th>
                    <th>Used Size (MB)</th>
                    <th>Used Size (GB)</th>
                    <th>Unused Size (MB)</th>
                    <th>Unused Size (GB)</th>
                </tr>' + 
                @tableResult + 
            N'</table>';

            INSERT INTO #DatabaseStats (DatabaseName, TableHTML)
            VALUES (@currentDB, @tableResult);
        END

        FETCH NEXT FROM db_cursor INTO @currentDB;
    END

    CLOSE db_cursor;
    DEALLOCATE db_cursor;

    -- Combine all database tables into final HTML
    SELECT @tableHTML = @styleBlock + 
        N'<div class="heading">Top 10 Largest Tables per Database Report</div>' +
        (SELECT STRING_AGG(CAST(TableHTML AS NVARCHAR(MAX)), '') 
         FROM #DatabaseStats);

    -- Clean up
    DROP TABLE #DatabaseStats;

    -- Send email
    DECLARE @subject NVARCHAR(MAX) = 'Top 10 Largest Tables per Database Report ' + 
        FORMAT(DATEADD(DAY, DATEDIFF(DAY, 0, GETDATE()), 0), 'dd-MM-yyyy') + 
        FORMAT(GETDATE(), ' hh:mm');

    EXEC msdb.dbo.sp_send_dbmail
        @profile_name = 'DBMail',
        @recipients = 'CSD.Support@treasury.gov.za',
        @subject = @subject,
        @body = @tableHTML,
        @body_format = 'HTML';
END;
GO
