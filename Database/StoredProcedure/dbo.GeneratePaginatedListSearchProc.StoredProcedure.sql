USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GeneratePaginatedListSearchProc]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GeneratePaginatedListSearchProc]
    @TableName SYSNAME,
    @Author NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SQL NVARCHAR(MAX) = '';
    DECLARE @IdentityColumn SYSNAME;
    DECLARE @IdentityType NVARCHAR(100);
    DECLARE @DefaultSortColumn SYSNAME;

    -- Get identity column
    SELECT TOP 1 
        @IdentityColumn = c.name,
        @DefaultSortColumn = c.name,
        @IdentityType = t.name +
                        CASE 
                            WHEN t.name IN ('varchar', 'nvarchar', 'char') THEN '(' + 
                                CASE 
                                    WHEN c.max_length = -1 THEN 'MAX'
                                    ELSE CAST(c.max_length AS VARCHAR) 
                                END + ')'
                            WHEN t.name IN ('decimal', 'numeric') THEN '(' + CAST(c.precision AS VARCHAR) + ',' + CAST(c.scale AS VARCHAR) + ')'
                            ELSE ''
                        END
    FROM sys.columns c
    JOIN sys.types t ON c.user_type_id = t.user_type_id
    WHERE c.object_id = OBJECT_ID(@TableName)
      AND c.is_identity = 1;

    IF @IdentityColumn IS NULL
    BEGIN
        RAISERROR('No identity column found on table %s.', 16, 1, @TableName);
        RETURN;
    END

    -- Build header and procedure definition
    SET @SQL += '-- =============================================' + CHAR(13)
              + '-- Author:      ' + @Author + CHAR(13)
              + '-- Create date: ' + CONVERT(VARCHAR, GETDATE(), 120) + CHAR(13)
              + '-- Description: Selects a list of all ' + @TableName + ' for the search criteria with pagination' + CHAR(13)
              + '-- =============================================' + CHAR(13)
              + 'CREATE OR ALTER PROCEDURE [dbo].[Get' + @TableName + 'ListSearchPaginated]' + CHAR(13)
              + '(' + CHAR(13)
              + '    @SearchValue VARCHAR(500),' + CHAR(13)
              + '    @PageNumber INT = 1,' + CHAR(13)
              + '    @PageSize INT = 10,' + CHAR(13)
              + '    @SortColumn VARCHAR(50) = ''' + @DefaultSortColumn + ''',' + CHAR(13)
              + '    @SortDirection VARCHAR(4) = ''ASC''' + CHAR(13)
              + ')' + CHAR(13)
              + 'AS' + CHAR(13)
              + 'BEGIN' + CHAR(13)
              + '    SET NOCOUNT ON;' + CHAR(13)
              + '    SET @SearchValue = ISNULL(@SearchValue, '''')' + CHAR(13)
              + '    SET @PageNumber = ISNULL(@PageNumber, 1)' + CHAR(13)
              + '    SET @PageSize = ISNULL(@PageSize, 10)' + CHAR(13)
              + '    SET @SortColumn = ISNULL(@SortColumn, ''' + @DefaultSortColumn + ''')' + CHAR(13)
              + '    SET @SortDirection = ISNULL(@SortDirection, ''ASC'')' + CHAR(13)
              + CHAR(13)
              + '    DECLARE @TotalRecords INT, @TotalPages INT' + CHAR(13)
              + '    SELECT @TotalRecords = COUNT(*) FROM [dbo].[' + @TableName + '] WHERE CAST([' + @IdentityColumn + '] AS VARCHAR) LIKE ''%'' + @SearchValue + ''%''' + CHAR(13)
              + '    SET @TotalPages = CEILING(@TotalRecords * 1.0 / @PageSize)' + CHAR(13)
              + CHAR(13)
              + '    IF @SortDirection NOT IN (''ASC'', ''DESC'') SET @SortDirection = ''ASC''' + CHAR(13);

    -- Filter sortable columns only
    DECLARE @SortableColumns NVARCHAR(MAX) = '';
    SELECT @SortableColumns += '''' + c.name + ''',' 
    FROM sys.columns c
    JOIN sys.types t ON c.user_type_id = t.user_type_id
    WHERE c.object_id = OBJECT_ID(@TableName)
      AND t.name NOT IN ('text', 'ntext', 'image', 'sql_variant', 'xml', 'hierarchyid', 'geometry', 'geography');

    SET @SortableColumns = LEFT(@SortableColumns, LEN(@SortableColumns) - 1); -- Remove trailing comma

    -- Validate sort column
    SET @SQL += '    IF @SortColumn NOT IN (' + @SortableColumns + ') SET @SortColumn = ''' + @DefaultSortColumn + '''' + CHAR(13);

    -- CTE
    SET @SQL += '    ;WITH CTE_Results AS (' + CHAR(13)
              + '        SELECT' + CHAR(13);

    SELECT @SQL += '            [' + c.name + '],' + CHAR(13)
    FROM sys.columns c
    WHERE c.object_id = OBJECT_ID(@TableName);

    SET @SQL = LEFT(@SQL, LEN(@SQL) - 2) + CHAR(13) -- remove trailing comma
             + '        FROM [dbo].[' + @TableName + ']' + CHAR(13)
             + '        WHERE CAST([' + @IdentityColumn + '] AS VARCHAR) LIKE ''%'' + @SearchValue + ''%''' + CHAR(13)
             + '    )' + CHAR(13)
             + '    SELECT *,' + CHAR(13)
             + '           @TotalRecords AS TotalRecords,' + CHAR(13)
             + '           @TotalPages AS TotalPages,' + CHAR(13)
             + '           @PageNumber AS CurrentPage' + CHAR(13)
             + '    FROM CTE_Results' + CHAR(13)
             + '    ORDER BY' + CHAR(13)
             + '        CASE WHEN @SortDirection = ''ASC'' THEN' + CHAR(13)
             + '            CASE @SortColumn' + CHAR(13);

    -- Sortable columns ASC
    SELECT @SQL += '                WHEN ''' + c.name + ''' THEN [' + c.name + ']' + CHAR(13)
    FROM sys.columns c
    JOIN sys.types t ON c.user_type_id = t.user_type_id
    WHERE c.object_id = OBJECT_ID(@TableName)
      AND t.name NOT IN ('text', 'ntext', 'image', 'sql_variant', 'xml', 'hierarchyid', 'geometry', 'geography');

    SET @SQL += '            END' + CHAR(13)
              + '        END ASC,' + CHAR(13)
              + '        CASE WHEN @SortDirection = ''DESC'' THEN' + CHAR(13)
              + '            CASE @SortColumn' + CHAR(13);

    -- Sortable columns DESC
    SELECT @SQL += '                WHEN ''' + c.name + ''' THEN [' + c.name + ']' + CHAR(13)
    FROM sys.columns c
    JOIN sys.types t ON c.user_type_id = t.user_type_id
    WHERE c.object_id = OBJECT_ID(@TableName)
      AND t.name NOT IN ('text', 'ntext', 'image', 'sql_variant', 'xml', 'hierarchyid', 'geometry', 'geography');

    SET @SQL += '            END' + CHAR(13)
              + '        END DESC' + CHAR(13)
              + '    OFFSET (@PageNumber - 1) * @PageSize ROWS' + CHAR(13)
              + '    FETCH NEXT @PageSize ROWS ONLY;' + CHAR(13)
              + 'END';

    -- Debug optional
    -- PRINT @SQL;

    EXEC sp_executesql @SQL;
END
GO
