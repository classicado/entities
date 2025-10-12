USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterCommodityProvinceDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MasterCommodityProvince
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterCommodityProvinceDetails]
    @MasterCommodityProvinceID INT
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
		[MasterCommodityProvinceID] = @MasterCommodityProvinceID
END

GO
