USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDBBBEEStatusLevelOfContributor]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDBBBEEStatusLevelOfContributor
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDBBBEEStatusLevelOfContributor]
    @BBBEEStatusLevelOfContributorID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@BBBEEStatusLevelOfContributorIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF ( @BBBEEStatusLevelOfContributorID = 0 )
        BEGIN
            INSERT INTO [dbo].[MDBBBEEStatusLevelOfContributor]
				([Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @BBBEEStatusLevelOfContributorIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDBBBEEStatusLevelOfContributor]
            SET
                [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [BBBEEStatusLevelOfContributorID] = @BBBEEStatusLevelOfContributorID;

            SET @BBBEEStatusLevelOfContributorIDOut = @BBBEEStatusLevelOfContributorID;
        END
END

GO
