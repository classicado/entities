USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEESectorCharterByInterfaceName]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Selects the details for the specified MDBBBEESectorCharter
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEESectorCharterByInterfaceName]
(
    @InterfaceValue VARCHAR(200)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED

	SELECT
        SectorCharterID,
		Name,
		Code,
		EffectiveDate,
		Revised,
		RevisedEffectiveDate,
		Repealed,
		RepealedEffectiveDate,
		ParentSectorCharterID,
		IsActive
	FROM
        [MDBBBEESectorCharter]
	WHERE
		UPPER(InterfaceValue) = UPPER(LTRIM(RTRIM(@InterfaceValue)))
END
GO
