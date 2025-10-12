USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestIndustryClassification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/07
-- Description:	Inserts or updates a RequestIndustryClassification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestIndustryClassification]
	 @RequestIndustryClassificationID INT
	,@RequestSupplierIdentificationID INT
	,@MDIndustryClassificationID INT
	,@RequestDetailID INT
	,@PercentageRanking DECIMAL(18, 2)
	,@CreatedUserID INT
	,@CreatedDate DATETIME
	,@EditUserID INT
	,@EditDate DATETIME
	,@RequestIndustryClassificationIDOut INT OUTPUT
	,@SubmitDate DATETIME = null
AS
BEGIN
    SET NOCOUNT ON;

    IF (@RequestIndustryClassificationID = 0)
        BEGIN
            INSERT INTO [dbo].[RequestIndustryClassification]
				([RequestSupplierIdentificationID]
				,[MDIndustryClassificationID]
				,[RequestDetailID]
				,[PercentageRanking]
				,[CoreIndustryIndicator]
				,[CreatedUserID]
				,[CreatedDate]
				,[EditUserID]
				,[EditDate]
				,[SubmitDate])
            VALUES
				(@RequestSupplierIdentificationID
				,@MDIndustryClassificationID
				,@RequestDetailID
				,@PercentageRanking
				,0
				,@CreatedUserID
				,@CreatedDate
				,@EditUserID
				,@EditDate
				,@SubmitDate);
                    
            SET @RequestIndustryClassificationIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[RequestIndustryClassification]
            SET
                 [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
				,[MDIndustryClassificationID] = @MDIndustryClassificationID
				,[RequestDetailID] = @RequestDetailID
				,[PercentageRanking] = @PercentageRanking
				,[CoreIndustryIndicator] = 0
				,[CreatedUserID] = @CreatedUserID
				,[CreatedDate] = @CreatedDate
				,[EditUserID] = @EditUserID
				,[EditDate] = @EditDate
				,[SubmitDate] = @SubmitDate
            WHERE
                [RequestIndustryClassificationID] = @RequestIndustryClassificationID;

            SET @RequestIndustryClassificationIDOut = @RequestIndustryClassificationID;
        END
END
GO
