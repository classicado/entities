USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GenerateSoftDeleteProc]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GenerateSoftDeleteProc]
    @TableName SYSNAME,
    @Author NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SQL NVARCHAR(MAX) = '';
    DECLARE @IdentityColumn SYSNAME;
    DECLARE @IdentityType NVARCHAR(100);

    -- Get the identity column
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

    -- Flags for optional columns
    DECLARE @HasDeleted BIT = 0, @HasIsDeleted BIT = 0, @HasDeletedDate BIT = 0, @HasDeletedByUserEmail BIT = 0;

    SELECT @HasDeleted = 1 
    FROM sys.columns 
    WHERE object_id = OBJECT_ID(@TableName) AND name = 'Deleted';

    SELECT @HasIsDeleted = 1 
    FROM sys.columns 
    WHERE object_id = OBJECT_ID(@TableName) AND name = 'IsDeleted';

    SELECT @HasDeletedDate = 1 
    FROM sys.columns 
    WHERE object_id = OBJECT_ID(@TableName) AND name = 'DeletedDate';

    SELECT @HasDeletedByUserEmail = 1 
    FROM sys.columns 
    WHERE object_id = OBJECT_ID(@TableName) AND name = 'DeletedByUserEmail';

    -- Begin procedure definition
    SET @SQL += '-- =============================================' + CHAR(13)
              + '-- Author:		' + @Author + CHAR(13)
              + '-- Create date: ' + CONVERT(VARCHAR, GETDATE(), 120) + CHAR(13)
              + '-- Description:	Soft deletes the specified ' + @TableName + CHAR(13)
              + '-- =============================================' + CHAR(13)
              + 'CREATE OR ALTER PROCEDURE [dbo].[SoftDelete' + @TableName + ']' + CHAR(13)
              + '(' + CHAR(13)
              + '    @' + @IdentityColumn + ' ' + @IdentityType + ',' + CHAR(13)
              + '    @DeletedByUserEmail VARCHAR(300),' + CHAR(13)
              + '    @IsDeleted BIT' + CHAR(13)
              + ')' + CHAR(13)
              + 'AS' + CHAR(13)
              + 'BEGIN' + CHAR(13)
              + '    SET NOCOUNT ON;' + CHAR(13)
              + '    UPDATE [dbo].[' + @TableName + ']' + CHAR(13)
              + '    SET' + CHAR(13);

    IF @HasDeleted = 1
        SET @SQL += '        [Deleted] = 1,' + CHAR(13);

    IF @HasIsDeleted = 1
        SET @SQL += '        [IsDeleted] = @IsDeleted,' + CHAR(13);

    IF @HasDeletedDate = 1
        SET @SQL += '        [DeletedDate] = GETDATE(),' + CHAR(13);

    IF @HasDeletedByUserEmail = 1
        SET @SQL += '        [DeletedByUserEmail] = @DeletedByUserEmail,' + CHAR(13);

    -- Trim trailing comma
    SET @SQL = LEFT(@SQL, LEN(@SQL) - 2) + CHAR(13);

    -- WHERE clause
    SET @SQL += '    WHERE [' + @IdentityColumn + '] = @' + @IdentityColumn + CHAR(13)
              + 'END';

    -- Execute the generated procedure
    EXEC sp_executesql @SQL;
END
GO
