USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestCommodityLocationList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestCommodityLocation for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestCommodityLocationList]
	@RequestCommodityID INT
AS
BEGIN
	SET NOCOUNT ON;
	
	SELECT
        [RequestCommodityLocationID],
        [RequestCommodityID],
        [DistrictID],
        [WardID]
        
	FROM
        [RequestCommodityLocation] WITH (NOLOCK)
	WHERE
		(
			[RequestCommodityID] = @RequestCommodityID
		)
END

GO
