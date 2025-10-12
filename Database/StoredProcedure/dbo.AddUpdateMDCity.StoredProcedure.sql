USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDCity]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDCity
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDCity]
    @CityID INT
   ,@MunicipalityID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@CityIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF ( @CityID = 0 )
        BEGIN
            INSERT  INTO [dbo].[MDCity]
				([MunicipalityID]
				,[Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@MunicipalityID
				,@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @CityIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDCity]
            SET
                 [MunicipalityID] = @MunicipalityID
                ,[Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [CityID] = @CityID;

            SET @CityIDOut = @CityID;
        END
END

GO
