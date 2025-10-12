USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEESectorCharterDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBBBEESectorCharter
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEESectorCharterDetails]
(
    @SectorCharterID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        SectorCharterID,
		Name,
		Code,
		IsActive,
		EffectiveDate,
		Revised,
		RevisedEffectiveDate,
		Repealed,
		RepealedEffectiveDate,
		ParentSectorCharterID
        
	FROM
        [MDBBBEESectorCharter]
	WHERE
		SectorCharterID = @SectorCharterID
        
END
GO
