USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDTaxClearanceExemptionReason]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDTaxClearanceExemptionReason
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDTaxClearanceExemptionReason]
    @TaxClearanceExemptionReasonID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@TaxClearanceExemptionReasonIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@TaxClearanceExemptionReasonID = 0)
        BEGIN
            INSERT  INTO [dbo].[MDTaxClearanceExemptionReason]
				([Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @TaxClearanceExemptionReasonIDOut = SCOPE_IDENTITY()
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDTaxClearanceExemptionReason]
            SET
                [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [TaxClearanceExemptionReasonID] = @TaxClearanceExemptionReasonID;

            SET @TaxClearanceExemptionReasonIDOut = @TaxClearanceExemptionReasonID;
        END
END

GO
