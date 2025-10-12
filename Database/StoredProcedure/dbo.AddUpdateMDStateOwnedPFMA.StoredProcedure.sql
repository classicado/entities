USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDStateOwnedPFMA]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDStateOwnedPFMA
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDStateOwnedPFMA]
    @StateOwnedPFMAID INT
   ,@ProvinceID INT
   ,@Name VARCHAR(500)
   ,@Code VARCHAR(10)
   ,@PFMASchedule VARCHAR(50)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@StateOwnedPFMAIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF ( @StateOwnedPFMAID = 0 )
        BEGIN
            INSERT INTO [dbo].[MDStateOwnedPFMA]
				([ProvinceID]
				,[Name]
				,[Code]
				,[PFMASchedule]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@ProvinceID
				,@Name
				,@Code
				,@PFMASchedule
				,@IsActive
				,@EffectiveDate);

            SET @StateOwnedPFMAIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDStateOwnedPFMA]
            SET
                 [ProvinceID] = @ProvinceID
                ,[Name] = @Name
                ,[Code] = @Code
                ,[PFMASchedule] = @PFMASchedule
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [StateOwnedPFMAID] = @StateOwnedPFMAID;

            SET @StateOwnedPFMAIDOut = @StateOwnedPFMAID;
        END
END

GO
