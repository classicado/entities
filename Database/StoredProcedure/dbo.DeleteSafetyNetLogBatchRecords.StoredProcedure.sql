USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSafetyNetLogBatchRecords]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified SafetyNetLogBatchRecords
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSafetyNetLogBatchRecords]
(
    @RecordID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM SafetyNetLogBatchRecords
    WHERE
        RecordID = @RecordID
        

END

GO
