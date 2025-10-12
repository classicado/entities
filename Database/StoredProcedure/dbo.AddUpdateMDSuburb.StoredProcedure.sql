USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSuburb]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDSuburb
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSuburb]
    @SuburbID INT
   ,@ProvinceID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@SuburbIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

--Check to insert
    IF ( @SuburbID = 0 )
        BEGIN
            INSERT  INTO [dbo].[MDSuburb]
				([Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @SuburbIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDSuburb]
            SET
                 [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [SuburbID] = @SuburbID;

            SET @SuburbIDOut = @SuburbID;
        END
END

GO
