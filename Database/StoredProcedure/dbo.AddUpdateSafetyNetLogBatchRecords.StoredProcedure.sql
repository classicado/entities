USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSafetyNetLogBatchRecords]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a SafetyNetLogBatchRecords
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSafetyNetLogBatchRecords]
(
    @RecordID int,
    @LogID int,
    @MasterBankID int,
    @RecordData XML,
    @RecordIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [SafetyNetLogBatchRecords] WHERE [LogID] = @LogID AND [MasterBankID] = @MasterBankID)
BEGIN

INSERT INTO [dbo].[SafetyNetLogBatchRecords]
(
    [LogID],
    [MasterBankID],
    [RecordData]
    
)
VALUES
(
    @LogID,
    @MasterBankID,
    @RecordData
    
)

SET @RecordIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[SafetyNetLogBatchRecords]
SET
    [RecordData] = @RecordData
    
WHERE
    [LogID] = @LogID 
	AND [MasterBankID] = @MasterBankID
    

SET @RecordIDOut = (SELECT TOP 1 RecordID FROM [SafetyNetLogBatchRecords] WHERE [LogID] = @LogID 
	AND [MasterBankID] = @MasterBankID)

END
END
GO
