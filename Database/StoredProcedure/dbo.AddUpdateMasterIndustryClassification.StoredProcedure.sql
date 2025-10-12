USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterIndustryClassification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/07
-- Description:	Inserts or updates a MasterIndustryClassification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterIndustryClassification]
	 @MasterIndustryClassificationID INT
	,@MasterSupplierIdentificationID INT
	,@MDIndustryClassificationID INT
	,@PercentageRanking DECIMAL(18, 2)
	,@CoreIndustryIndicator BIT
	,@CreatedUserID INT
	,@CreatedDate DATETIME
	,@EditUserID INT
	,@EditDate DATETIME
	,@MasterIndustryClassificationIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@MasterIndustryClassificationID = 0)
        BEGIN

            INSERT  INTO [dbo].[MasterIndustryClassification]
                    ([MasterSupplierIdentificationID]
                    ,[MDIndustryClassificationID]
                    ,[PercentageRanking]
                    ,[CoreIndustryIndicator]
					,[CreatedUserID]
                    ,[CreatedDate]
                    ,[EditUserID]
                    ,[EditDate])
            VALUES
                    (@MasterSupplierIdentificationID
                    ,@MDIndustryClassificationID
                    ,@PercentageRanking
                    ,@CoreIndustryIndicator
					,@CreatedUserID
					,@CreatedDate
					,@EditUserID
					,@EditDate);

            SET @MasterIndustryClassificationIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MasterIndustryClassification]
            SET
				 [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
				,[MDIndustryClassificationID] = @MDIndustryClassificationID
				,[PercentageRanking] = @PercentageRanking
				,[CoreIndustryIndicator] = @CoreIndustryIndicator
				,[CreatedUserID] = @CreatedUserID
				,[CreatedDate] = @CreatedDate
				,[EditUserID] = @EditUserID
				,[EditDate] = @EditDate
            WHERE
                [MasterIndustryClassificationID] = @MasterIndustryClassificationID;

            SET @MasterIndustryClassificationIDOut = @MasterIndustryClassificationID;
        END
END
GO
