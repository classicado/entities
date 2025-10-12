USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEESectorCharterListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDBBBEESectorCharter for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEESectorCharterListSearch]
(
	@SearchValue Varchar(500),
	@SectorCharterID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        SectorCharterID,
		Name,
		Code,
		IsActive,
		EffectiveDate,
		ISNULL(Revised, 0) AS Revised,
		ISNULL(RevisedEffectiveDate, '1900/01/01') AS RevisedEffectiveDate,
		ISNULL(Repealed, 0) AS Repealed,
		ISNULL(RepealedEffectiveDate, '1900/01/01') AS RepealedEffectiveDate,
		ISNULL(ParentSectorCharterID, 0) AS ParentSectorCharterID
	FROM
        [MDBBBEESectorCharter]
	WHERE
		(
			[Name] Like '%' + @SearchValue + '%'
		)
		AND IsActive = 1
		AND 
		(
			(@SectorCharterID = 0 AND ParentSectorCharterID is null)
			OR
			(@SectorCharterID <> 0 AND ParentSectorCharterID = @SectorCharterID)
		)
	ORDER BY
		[Name]
END
GO
