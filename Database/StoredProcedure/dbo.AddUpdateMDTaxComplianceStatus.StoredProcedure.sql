USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDTaxComplianceStatus]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDTaxComplianceStatus
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDTaxComplianceStatus]
    @TaxComplianceStatusID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(5)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@TaxComplianceStatusIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@TaxComplianceStatusID = 0)
        BEGIN
            INSERT  INTO [dbo].[MDTaxComplianceStatus]
                    ([Name]
                    ,[Code]
                    ,[IsActive]
                    ,[EffectiveDate])
            VALUES
                    (@Name
                    ,@Code
                    ,@IsActive
                    ,@EffectiveDate);

            SET @TaxComplianceStatusIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDTaxComplianceStatus]
            SET
                 [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [TaxComplianceStatusID] = @TaxComplianceStatusID;

            SET @TaxComplianceStatusIDOut = @TaxComplianceStatusID;
        END
END

GO
