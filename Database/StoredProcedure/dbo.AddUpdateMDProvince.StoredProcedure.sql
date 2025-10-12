USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDProvince]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDProvince
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDProvince]
    @ProvinceID INT
   ,@CountryID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@ProvinceIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF ( @ProvinceID = 0 )
        BEGIN

            INSERT  INTO [dbo].[MDProvince]
				([CountryID]
				,[Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@CountryID
				,@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @ProvinceIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDProvince]
            SET
                 [CountryID] = @CountryID
                ,[Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [ProvinceID] = @ProvinceID;

            SET @ProvinceIDOut = @ProvinceID;
        END
END

GO
