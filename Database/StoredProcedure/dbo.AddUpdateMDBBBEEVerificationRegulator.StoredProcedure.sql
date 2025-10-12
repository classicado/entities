USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDBBBEEVerificationRegulator]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDBBBEEVerificationRegulator
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDBBBEEVerificationRegulator]
    @BBBEEVerificationRegulatorID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME = '1900-01-01'
   ,@BBBEEVerificationRegulatorIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF ( @BBBEEVerificationRegulatorID = 0 )
        BEGIN
            INSERT  INTO [dbo].[MDBBBEEVerificationRegulator]
				([BBBEEVerificationRegulatorID]
				,[Code]
				,[Name]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@BBBEEVerificationRegulatorID
				,@Code
				,@Name
				,@IsActive
				,@EffectiveDate);
				      
            SET @BBBEEVerificationRegulatorIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDBBBEEVerificationRegulator]
            SET
                [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [BBBEEVerificationRegulatorID] = @BBBEEVerificationRegulatorID;

            SET @BBBEEVerificationRegulatorIDOut = @BBBEEVerificationRegulatorID;
        END
END

GO
