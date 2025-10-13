USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteCriteriaByRFQID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[DeleteCriteriaByRFQID]
    @RFQID INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRANSACTION;

    BEGIN TRY
        -- Soft delete related Criteria Entries
        UPDATE [RFQCriteriaEntry]
        SET Deleted = 1
        WHERE RFQID = @RFQID;

        -- Soft delete related Attachments
        UPDATE [RFQCriteriaAttachments]
        SET Deleted = 1
        WHERE RFQID = @RFQID;

        -- Soft delete Criteria itself
        UPDATE [RFQCriteria]
        SET Deleted = 1
        WHERE RFQID = @RFQID;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO
