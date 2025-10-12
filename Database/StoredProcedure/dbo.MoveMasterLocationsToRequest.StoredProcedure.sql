USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MoveMasterLocationsToRequest]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestCommodity
-- USAGE EXEC [dbo].[GetCommodityDetails] 1,0
-- =============================================
CREATE PROCEDURE [dbo].[MoveMasterLocationsToRequest]
(
    @RequestCommodityID int,
	@MasterCommodityID int
)
AS
BEGIN
	SET NOCOUNT ON;

	INSERT INTO RequestCommodityLocation
	(
		RequestCommodityID,
		DistrictID,
		WardID
	)
	SELECT 
		@RequestCommodityID,
		mcl.DistrictID,
		mcl.WardID
	FROM MasterCommodityLocation mcl WITH(NOLOCK)
	WHERE mcl.MasterCommodityID = @MasterCommodityID
END
GO
