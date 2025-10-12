USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDCountry]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDCountry
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDCountry]
     @CountryID INT
    ,@Name VARCHAR(50)
    ,@Code VARCHAR(10)
    ,@IsActive BIT
    ,@EffectiveDate DATETIME
	,@CIPCName VARCHAR(100)
    ,@CIPCCode VARCHAR(10)
    ,@CountryIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@CountryID = 0 )
        BEGIN
            INSERT INTO [dbo].[MDCountry]
				([Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate]
				,[CIPCName]
		       ,[CIPCCode])
            VALUES
				(@Name
				,@Code
				,@IsActive
				,@EffectiveDate
				,@CIPCName
				,@CIPCCode);

            SET @CountryIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDCountry]
            SET
                 [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
				,[CIPCName] = @CIPCName
				,[CIPCCode] = @CIPCCode
            WHERE
                [CountryID] = @CountryID;

            SET @CountryIDOut = @CountryID;
        END
END
GO
