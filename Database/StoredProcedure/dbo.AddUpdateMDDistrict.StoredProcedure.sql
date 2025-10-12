USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDDistrict]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-08-03
-- Description:	Inserts or updates a MDDistrict
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDDistrict]
    @DistrictID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@ProvinceID INT
   ,@DistrictIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    --Check to insert
    IF (@DistrictID = 0)
        BEGIN
			INSERT  INTO [dbo].[MDDistrict]
				([Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate]
				,[ProvinceID])
            VALUES
				(@Name
				,@Code
				,@IsActive
				,@EffectiveDate
				,@ProvinceID)

            SET @DistrictIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDDistrict]
            SET
                [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
                ,[ProvinceID] = @ProvinceID
            WHERE
                [DistrictID] = @DistrictID;

            SET @DistrictIDOut = @DistrictID;
        END
END

GO
