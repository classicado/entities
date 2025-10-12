USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateBulkCommodityFileJob]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateBulkCommodityFileJob]
(
    @BulkFileJobID int,
    @StartTime datetime,
    @EndTime datetime,
    @Trigger varchar(30),
    @TotalSuppliersCount int,
    @Status varchar(50),
    @ErrorMessage varchar(500),
    @CreatedDate datetime,
    @BulkFileJobIDOut int Output,
    @BatchSize int
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@BulkFileJobID = 0)
	BEGIN

			INSERT INTO [dbo].[BulkCommodityFileJob]
			(
				[StartTime],
				[EndTime],
				[Trigger],
				[TotalSuppliersCount],
				[Status],
				[ErrorMessage],
				[CreatedDate],
				[BatchSize]
    
			)
			VALUES
			(
				@StartTime,
				@EndTime,
				@Trigger,
				@TotalSuppliersCount,
				@Status,
				@ErrorMessage,
				@CreatedDate,
				@BatchSize
			)

			SET @BulkFileJobIDOut = SCOPE_IDENTITY()

			END
	ELSE
			BEGIN

			UPDATE [dbo].[BulkCommodityFileJob]
			SET
				[StartTime] = @StartTime,
				[EndTime] = @EndTime,
				[Trigger] = @Trigger,
				[TotalSuppliersCount] = @TotalSuppliersCount,
				[Status] = @Status,
				[ErrorMessage] = @ErrorMessage,
				[CreatedDate] = @CreatedDate,
				[BatchSize] = @BatchSize
    
			WHERE
				BulkCommodityFileJobID = @BulkFileJobID
    

			SET @BulkFileJobIDOut = @BulkFileJobID

			END
	END
GO
