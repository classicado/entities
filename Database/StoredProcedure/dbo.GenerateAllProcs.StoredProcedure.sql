USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GenerateAllProcs]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GenerateAllProcs]
    @TableName NVARCHAR(128),
    @Author NVARCHAR(128),
    @Override BIT = 0 -- Default is not to override existing procedures
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @ProcName NVARCHAR(256);
    DECLARE @SQL NVARCHAR(MAX);
    DECLARE @ProcExists INT;
    
    -- 1. Generate AddUpdate Procedure
    SET @ProcName = 'AddUpdate' + @TableName;
    
    SELECT @ProcExists = COUNT(*) 
    FROM sys.procedures 
    WHERE name = @ProcName AND schema_id = SCHEMA_ID('dbo');
    
    IF @ProcExists = 0 OR @Override = 1
    BEGIN
        -- If procedure exists and override is enabled, drop it first
        IF @ProcExists = 1 AND @Override = 1
        BEGIN
            SET @SQL = 'DROP PROCEDURE dbo.' + @ProcName;
            EXEC sp_executesql @SQL;
            PRINT 'Dropped existing procedure: ' + @ProcName;
        END
        
        EXEC dbo.GenerateAddUpdateProc @TableName = @TableName, @Author = @Author;
        PRINT 'Generated procedure: ' + @ProcName;
    END
    ELSE
    BEGIN
        PRINT 'Procedure already exists: ' + @ProcName + ' (skipped)';
    END
    
    -- 2. Generate GetDetails Procedure
    SET @ProcName = 'Get' + @TableName + 'Details';
    
    SELECT @ProcExists = COUNT(*) 
    FROM sys.procedures 
    WHERE name = @ProcName AND schema_id = SCHEMA_ID('dbo');
    
    IF @ProcExists = 0 OR @Override = 1
    BEGIN
        -- If procedure exists and override is enabled, drop it first
        IF @ProcExists = 1 AND @Override = 1
        BEGIN
            SET @SQL = 'DROP PROCEDURE dbo.' + @ProcName;
            EXEC sp_executesql @SQL;
            PRINT 'Dropped existing procedure: ' + @ProcName;
        END
        
        EXEC dbo.GenerateGetDetailsProc @TableName = @TableName, @Author = @Author;
        PRINT 'Generated procedure: ' + @ProcName;
    END
    ELSE
    BEGIN
        PRINT 'Procedure already exists: ' + @ProcName + ' (skipped)';
    END
    
    -- 3. Generate GetListSearch Procedure
    SET @ProcName = 'Get' + @TableName + 'ListSearch';
    
    SELECT @ProcExists = COUNT(*) 
    FROM sys.procedures 
    WHERE name = @ProcName AND schema_id = SCHEMA_ID('dbo');
    
    IF @ProcExists = 0 OR @Override = 1
    BEGIN
        -- If procedure exists and override is enabled, drop it first
        IF @ProcExists = 1 AND @Override = 1
        BEGIN
            SET @SQL = 'DROP PROCEDURE dbo.' + @ProcName;
            EXEC sp_executesql @SQL;
            PRINT 'Dropped existing procedure: ' + @ProcName;
        END
        
        EXEC dbo.GenerateGetListSearchProc @TableName = @TableName, @Author = @Author;
        PRINT 'Generated procedure: ' + @ProcName;
    END
    ELSE
    BEGIN
        PRINT 'Procedure already exists: ' + @ProcName + ' (skipped)';
    END
    







 -- 3. Generate ListSearchPaginated Procedure
    SET @ProcName = 'Get' + @TableName + 'ListSearchPaginated';
    
    SELECT @ProcExists = COUNT(*) 
    FROM sys.procedures 
    WHERE name = @ProcName AND schema_id = SCHEMA_ID('dbo');
    
    IF @ProcExists = 0 OR @Override = 1
    BEGIN
        -- If procedure exists and override is enabled, drop it first
        IF @ProcExists = 1 AND @Override = 1
        BEGIN
            SET @SQL = 'DROP PROCEDURE dbo.' + @ProcName;
            EXEC sp_executesql @SQL;
            PRINT 'Dropped existing procedure: ' + @ProcName;
        END
        
        EXEC dbo.GeneratePaginatedListSearchProc @TableName = @TableName, @Author = @Author;
        PRINT 'Generated procedure: ' + @ProcName;
    END
    ELSE
    BEGIN
        PRINT 'Procedure already exists: ' + @ProcName + ' (skipped)';
    END







    -- 4. Generate Delete Procedure
    SET @ProcName = 'Delete' + @TableName;
    
    SELECT @ProcExists = COUNT(*) 
    FROM sys.procedures 
    WHERE name = @ProcName AND schema_id = SCHEMA_ID('dbo');
    
    IF @ProcExists = 0 OR @Override = 1
    BEGIN
        -- If procedure exists and override is enabled, drop it first
        IF @ProcExists = 1 AND @Override = 1
        BEGIN
            SET @SQL = 'DROP PROCEDURE dbo.' + @ProcName;
            EXEC sp_executesql @SQL;
            PRINT 'Dropped existing procedure: ' + @ProcName;
        END
        
        EXEC dbo.GenerateDeleteProc @TableName = @TableName, @Author = @Author;
        PRINT 'Generated procedure: ' + @ProcName;
    END
    ELSE
    BEGIN
        PRINT 'Procedure already exists: ' + @ProcName + ' (skipped)';
    END
    
    -- 5. Generate SoftDelete Procedure
    SET @ProcName = 'SoftDelete' + @TableName;
    
    SELECT @ProcExists = COUNT(*) 
    FROM sys.procedures 
    WHERE name = @ProcName AND schema_id = SCHEMA_ID('dbo');
    
    IF @ProcExists = 0 OR @Override = 1
    BEGIN
        -- If procedure exists and override is enabled, drop it first
        IF @ProcExists = 1 AND @Override = 1
        BEGIN
            SET @SQL = 'DROP PROCEDURE dbo.' + @ProcName;
            EXEC sp_executesql @SQL;
            PRINT 'Dropped existing procedure: ' + @ProcName;
        END
        
        EXEC dbo.GenerateSoftDeleteProc @TableName = @TableName, @Author = @Author;
        PRINT 'Generated procedure: ' + @ProcName;
    END
    ELSE
    BEGIN
        PRINT 'Procedure already exists: ' + @ProcName + ' (skipped)';
    END
    
    PRINT 'All procedures have been processed for table: ' + @TableName;
END
GO
