USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQCriteriaByRFQID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetRFQCriteriaByRFQID]
    @RFQID INT
AS
BEGIN

    SET NOCOUNT ON;

    SELECT 
        [CriteriaID],
        [RFQID],
        [CriteriaDescription],
        [Weight],
        [CreatedUserID],
        [CreatedDate],
        [EditedUserID],
        [EditedDate],
        [FunctionalityEvaluationRequired],
        [MinimumThresholdScore],
        [MaximumScore],
        [Deleted]
    FROM 
        [RFQCriteria]
    WHERE 
        [RFQID] = @RFQID;
END;
GO
