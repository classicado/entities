USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSANASBBBEEVerificationAgency]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDSANASBBBEEVerificationAgency
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSANASBBBEEVerificationAgency]
    @SANASBBBEEVerificationAgencyID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@VerificationRegulator VARCHAR(25)
   ,@PracticeNumber VARCHAR(15)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@SANASBBBEEVerificationAgencyIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF ( @SANASBBBEEVerificationAgencyID = 0 )
        BEGIN
            INSERT INTO [dbo].[MDSANASBBBEEVerificationAgency]
				([Name]
				,[Code]
				,[VerificationRegulator]
				,[PracticeNumber]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@Name
				,@Code
				,@VerificationRegulator
				,@PracticeNumber
				,@IsActive
				,@EffectiveDate);

            SET @SANASBBBEEVerificationAgencyIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDSANASBBBEEVerificationAgency]
            SET
                [Name] = @Name
                ,[Code] = @Code
                ,[VerificationRegulator] = @VerificationRegulator
                ,[PracticeNumber] = @PracticeNumber
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [SANASBBBEEVerificationAgencyID] = @SANASBBBEEVerificationAgencyID;

            SET @SANASBBBEEVerificationAgencyIDOut = @SANASBBBEEVerificationAgencyID;
        END
END

GO
