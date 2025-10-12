USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestCommodityProvinceList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestCommodityProvince for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestCommodityProvinceList]
	@RequestCommodityID Varchar(500)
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
		(
			[RequestCommodityID] = @RequestCommodityID
		)
END

GO
