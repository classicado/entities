USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CompareAndUpdateTables]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Mphoke Mashabela
-- Create date: 2024/06/04
-- Description:	  This stored proc takes data from database A into dabase B without compromising the existing table ID in B
-- =================================================================================================== 


CREATE PROCEDURE [dbo].[CompareAndUpdateTables]
    @SourceDB NVARCHAR(128),
    @DestinationDB NVARCHAR(128),
    @TableName NVARCHAR(128),
    @PrimaryKey NVARCHAR(128)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SQL NVARCHAR(MAX);
    DECLARE @ColumnList NVARCHAR(MAX);
    DECLARE @UpdateList NVARCHAR(MAX);
    DECLARE @ComparisonList NVARCHAR(MAX);

    -- Get the list of columns for the INSERT statement, excluding the primary key
    SELECT @ColumnList = STRING_AGG(QUOTENAME(COLUMN_NAME), ', ')
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = @TableName AND TABLE_SCHEMA = 'dbo'
          AND COLUMN_NAME != @PrimaryKey;

    -- Create the list of columns for the SET clause in the UPDATE statement
    SELECT @UpdateList = STRING_AGG(QUOTENAME(COLUMN_NAME) + ' = src.' + QUOTENAME(COLUMN_NAME), ', ')
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = @TableName AND TABLE_SCHEMA = 'dbo'
          AND COLUMN_NAME != @PrimaryKey;

    -- Create the list of columns for the comparison in the WHEN MATCHED clause
    SELECT @ComparisonList = STRING_AGG(
        'dest.' + QUOTENAME(COLUMN_NAME) + 
        CASE 
            WHEN DATA_TYPE IN ('char', 'varchar', 'nchar', 'nvarchar', 'text', 'ntext') 
            THEN ' COLLATE Latin1_General_CI_AS' 
            ELSE '' 
        END + 
        ' <> src.' + QUOTENAME(COLUMN_NAME) + 
        CASE 
            WHEN DATA_TYPE IN ('char', 'varchar', 'nchar', 'nvarchar', 'text', 'ntext') 
            THEN ' COLLATE Latin1_General_CI_AS' 
            ELSE '' 
        END, ' OR ')
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = @TableName AND TABLE_SCHEMA = 'dbo'
          AND COLUMN_NAME != @PrimaryKey;

    -- Build the dynamic SQL statement
    SET @SQL = N'MERGE ' + QUOTENAME(@DestinationDB) + '.dbo.' + QUOTENAME(@TableName) + ' AS dest ' +
               'USING ' + QUOTENAME(@SourceDB) + '.dbo.' + QUOTENAME(@TableName) + ' AS src ' +
               'ON dest.' + QUOTENAME(@PrimaryKey) + ' = src.' + QUOTENAME(@PrimaryKey) + ' ' +
               'WHEN MATCHED AND (' + @ComparisonList + ') THEN ' +
               'UPDATE SET ' + @UpdateList + ' ' +
               'WHEN NOT MATCHED BY TARGET THEN ' +
               'INSERT (' + @ColumnList + ') ' +
               'VALUES (' + @ColumnList + ');';

    -- Print the SQL for debugging (optional)
    PRINT @SQL;

    -- Execute the dynamic SQL statement
    EXEC sp_executesql @SQL;
END;
GO
