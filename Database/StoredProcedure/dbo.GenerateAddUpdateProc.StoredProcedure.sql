USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GenerateAddUpdateProc]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GenerateAddUpdateProc]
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

    -- Exit early if identity not found
    IF @IdentityColumn IS NULL
    BEGIN
        RAISERROR('No identity column found for table %s.', 16, 1, @TableName);
        RETURN;
    END

    -- Start building header
    SET @SQL += '-- =============================================' + CHAR(13)
              + '-- Author:		' + @Author + CHAR(13)
              + '-- Create date: ' + CONVERT(VARCHAR, GETDATE(), 120) + CHAR(13)
              + '-- Description:	Inserts or updates a ' + @TableName + CHAR(13)
              + '-- =============================================' + CHAR(13)
              + 'CREATE OR ALTER PROCEDURE [dbo].[AddUpdate' + @TableName + ']' + CHAR(13)
              + '(' + CHAR(13)
              + '    @' + @IdentityColumn + ' ' + @IdentityType + ',' + CHAR(13);

    -- Add columns
    SELECT @SQL += 
        '    @' + c.name + ' ' + 
        t.name + 
        CASE 
            WHEN t.name IN ('varchar', 'nvarchar', 'char') THEN '(' + 
                CASE 
                    WHEN c.max_length = -1 THEN 'MAX'
                    ELSE CAST(c.max_length AS VARCHAR) 
                END + ')'
            WHEN t.name IN ('decimal', 'numeric') THEN '(' + CAST(c.precision AS VARCHAR) + ',' + CAST(c.scale AS VARCHAR) + ')'
            ELSE ''
        END + ',' + CHAR(13)
    FROM sys.columns c
    INNER JOIN sys.types t ON c.user_type_id = t.user_type_id
    WHERE c.object_id = OBJECT_ID(@TableName)
      AND c.is_identity = 0;

    -- Output param
    SET @SQL += '    @' + @IdentityColumn + 'Out ' + @IdentityType + ' OUTPUT' + CHAR(13) + ')' + CHAR(13);

    -- Begin block
    SET @SQL += 'AS' + CHAR(13) + 'BEGIN' + CHAR(13) + '    SET NOCOUNT ON;' + CHAR(13)
             + '    --Check to insert' + CHAR(13)
             + '    IF(@' + @IdentityColumn + ' = 0)' + CHAR(13)
             + '    BEGIN' + CHAR(13)
             + '        INSERT INTO [dbo].[' + @TableName + ']' + CHAR(13)
             + '        (' + CHAR(13);

    -- Column list for INSERT
    SELECT @SQL += '            [' + c.name + '],' + CHAR(13)
    FROM sys.columns c
    WHERE c.object_id = OBJECT_ID(@TableName)
      AND c.is_identity = 0;

    SET @SQL = LEFT(@SQL, LEN(@SQL) - 2) + CHAR(13) + '        )' + CHAR(13) + '        VALUES' + CHAR(13) + '        (' + CHAR(13);

    -- VALUES list
    SELECT @SQL += '            @' + c.name + ',' + CHAR(13)
    FROM sys.columns c
    WHERE c.object_id = OBJECT_ID(@TableName)
      AND c.is_identity = 0;

    SET @SQL = LEFT(@SQL, LEN(@SQL) - 2) + CHAR(13) + '        )' + CHAR(13)
             + '        SET @' + @IdentityColumn + 'Out = SCOPE_IDENTITY()' + CHAR(13)
             + '    END' + CHAR(13)
             + '    ELSE' + CHAR(13)
             + '    BEGIN' + CHAR(13)
             + '        UPDATE [dbo].[' + @TableName + ']' + CHAR(13)
             + '        SET' + CHAR(13);

    SELECT @SQL += '            [' + c.name + '] = @' + c.name + ',' + CHAR(13)
    FROM sys.columns c
    WHERE c.object_id = OBJECT_ID(@TableName)
      AND c.is_identity = 0;

    SET @SQL = LEFT(@SQL, LEN(@SQL) - 2) + CHAR(13)
             + '        WHERE ' + @IdentityColumn + ' = @' + @IdentityColumn + CHAR(13)
             + '        SET @' + @IdentityColumn + 'Out = @' + @IdentityColumn + CHAR(13)
             + '    END' + CHAR(13) + 'END';

    -- Execute the dynamic SQL to create the procedure
    EXEC sp_executesql @SQL;
END
GO
