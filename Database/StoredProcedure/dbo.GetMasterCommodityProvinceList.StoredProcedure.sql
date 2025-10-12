USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterCommodityProvinceList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MasterCommodityProvince for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterCommodityProvinceList]
	@MasterCommodityID INT
AS
BEGIN
	SET NOCOUNT ON;
	
	SELECT
        [MasterCommodityProvinceID],
        [MasterCommodityID],
        [ProvinceID]        
	FROM
        [MasterCommodityProvince] WITH (NOLOCK)
	WHERE
		(
			[MasterCommodityID] = @MasterCommodityID
		)
END

GO
