USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateRFQMaximumScore]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[UpdateRFQMaximumScore]
(
    @RFQID int,
    @NewMaximumScore int
)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE [dbo].[RFQ]
    SET 
        [MaximumScore] = @NewMaximumScore
    WHERE 
        [RFQID] = @RFQID;

END
GO
