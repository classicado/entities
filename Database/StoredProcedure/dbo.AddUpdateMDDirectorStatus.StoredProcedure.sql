USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDDirectorStatus]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDDirectorStatus
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDDirectorStatus]
     @DirectorStatusID INT
    ,@Name VARCHAR(50)
    ,@Code VARCHAR(10)
    ,@IsActive BIT
    ,@EffectiveDate DATETIME
    ,@DirectorStatusIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@DirectorStatusID = 0 )
        BEGIN
            INSERT  INTO [dbo].[MDDirectorStatus]
				([Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @DirectorStatusID = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDDirectorStatus]
            SET
                 [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [DirectorStatusID] = @DirectorStatusID;

            SET @DirectorStatusIDOut = @DirectorStatusID;
        END
END
GO
