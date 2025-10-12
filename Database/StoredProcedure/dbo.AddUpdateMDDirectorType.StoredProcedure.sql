USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDDirectorType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDDirectorType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDDirectorType]
    @DirectorTypeID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@DirectorTypeIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF ( @DirectorTypeID = 0 )
        BEGIN
            INSERT  INTO [dbo].[MDDirectorType]
                    ([Name]
                    ,[Code]
                    ,[IsActive]
                    ,[EffectiveDate])
            VALUES
                    (@Name
                    ,@Code
                    ,@IsActive
                    ,@EffectiveDate);

            SET @DirectorTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDDirectorType]
            SET
                [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [DirectorTypeID] = @DirectorTypeID;

            SET @DirectorTypeIDOut = @DirectorTypeID;
        END
END

GO
