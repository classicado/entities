USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateBulkFileJob]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a BulkFileJob
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateBulkFileJob]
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

INSERT INTO [dbo].[BulkFileJob]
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

UPDATE [dbo].[BulkFileJob]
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
    BulkFileJobID = @BulkFileJobID
    

SET @BulkFileJobIDOut = @BulkFileJobID

END
END

GO
