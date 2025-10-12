USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRFQGoals]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[DeleteRFQGoals]
    @RFQIDList NVARCHAR(MAX) -- Comma-separated list of RFQIDs
AS
BEGIN
    SET NOCOUNT ON;

    -- Update the table to mark rows as soft deleted
    UPDATE [dbo].RFQGoals
    SET [Deleted] = 1
    WHERE [GoalId] IN (
        SELECT CAST(Value AS INT) FROM dbo.FnSplit(@RFQIDList, ',')
    );

    -- Return the number of rows affected
    SELECT @@ROWCOUNT AS RowsUpdated;
END
GO
