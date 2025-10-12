USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDMunicipality]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDMunicipality
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDMunicipality]
    @MunicipalityID INT
   ,@DistrictID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@MunicipalityIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@MunicipalityID = 0)
        BEGIN
            INSERT INTO [dbo].[MDMunicipality]
				([MunicipalityID]
				,[DistrictID]
				,[Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@MunicipalityID
				,@DistrictID
				,@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @MunicipalityIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDMunicipality]
            SET
                [MunicipalityID] = @MunicipalityID
				,[DistrictID] = @DistrictID
                ,[Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [MunicipalityID] = @MunicipalityID;

            SET @MunicipalityIDOut = @MunicipalityID;
        END
END

GO
