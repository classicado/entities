USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MoveMasterProvincesToRequest]    Script Date: 2025-10-12 12:09:44 PM ******/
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
CREATE PROCEDURE [dbo].[MoveMasterProvincesToRequest]
(
    @RequestCommodityID int,
	@MasterCommodityID int
)
AS
BEGIN
	SET NOCOUNT ON;

	INSERT INTO RequestCommodityProvince
	(
		RequestCommodityID,
		ProvinceID
	)
	SELECT 
		@RequestCommodityID,
		mcp.ProvinceID
	FROM MasterCommodityProvince mcp WITH(NOLOCK)
	WHERE mcp.MasterCommodityID = @MasterCommodityID
END
GO
