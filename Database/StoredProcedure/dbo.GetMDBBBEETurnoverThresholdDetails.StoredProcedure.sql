USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEETurnoverThresholdDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBBBEETurnoverThreshold
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEETurnoverThresholdDetails]
(
    @TurnoverThresholdID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        TurnoverThresholdID,
		SectorCharterID,
		EnterpriseTypeID,
		OldThresholdMin,
		OldThresholdMax,
		NewThresholdMin,
		NewThresholdMax,
		IsActive,
		EffectiveDate
	FROM
        [MDBBBEETurnoverThreshold]
	WHERE
		TurnoverThresholdID = @TurnoverThresholdID
        
END
GO
