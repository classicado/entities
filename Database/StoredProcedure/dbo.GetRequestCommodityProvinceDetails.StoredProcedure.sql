USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestCommodityProvinceDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestCommodityProvince
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestCommodityProvinceDetails]
    @RequestCommodityProvinceID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [RequestCommodityProvinceID],
        [RequestCommodityID],
        [ProvinceID]
        
	FROM
        [RequestCommodityProvince] WITH (NOLOCK)
	WHERE
		[RequestCommodityProvinceID] = @RequestCommodityProvinceID
END

GO
