USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GenerateGetListSearchProc]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GenerateGetListSearchProc]
    @TableName SYSNAME,
    @Author NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SQL NVARCHAR(MAX) = '';
    DECLARE @IdentityColumn SYSNAME;
    DECLARE @IdentityType NVARCHAR(100);

    -- Get identity column
    SELECT TOP 1 
        @IdentityColumn = c.name,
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
    INNER JOIN sys.types t ON c.user_type_id = t.user_type_id
    WHERE c.object_id = OBJECT_ID(@TableName)
    AND c.is_identity = 1;

    IF @IdentityColumn IS NULL
    BEGIN
        RAISERROR('No identity column found for table %s.', 16, 1, @TableName);
        RETURN;
    END

    -- Build header and parameters
    SET @SQL += '-- =============================================' + CHAR(13)
              + '-- Author:		' + @Author + CHAR(13)
              + '-- Create date: ' + CONVERT(VARCHAR, GETDATE(), 120) + CHAR(13)
              + '-- Description:	Selects a list of all ' + @TableName + ' for the search criteria' + CHAR(13)
              + '-- =============================================' + CHAR(13)
              + 'CREATE OR ALTER PROCEDURE [dbo].[Get' + @TableName + 'ListSearch]' + CHAR(13)
              + '(' + CHAR(13)
              + '    @SearchValue VARCHAR(500)' + CHAR(13)
              + ')' + CHAR(13)
              + 'AS' + CHAR(13)
              + 'BEGIN' + CHAR(13)
              + '    SET NOCOUNT ON;' + CHAR(13)
              + '    SET @SearchValue = ISNULL(@SearchValue, '''')' + CHAR(13)
              + '    SELECT' + CHAR(13);

    -- Columns (including identity)
    SELECT @SQL += '        [' + c.name + '],' + CHAR(13)
    FROM sys.columns c
    WHERE c.object_id = OBJECT_ID(@TableName);

    SET @SQL = LEFT(@SQL, LEN(@SQL) - 2) + CHAR(13)
             + '    FROM [dbo].[' + @TableName + ']' + CHAR(13)
             + '    WHERE [' + @IdentityColumn + '] LIKE ''%'' + @SearchValue + ''%''' + CHAR(13)
             + '    ORDER BY [' + @IdentityColumn + '] DESC' + CHAR(13)
             + 'END';

    -- Execute it
    EXEC sp_executesql @SQL;
END
GO
