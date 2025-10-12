USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestCommodityLocationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestCommodityLocation
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestCommodityLocationDetails]
    @RequestCommodityLocationID INT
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
		[RequestCommodityLocationID] = @RequestCommodityLocationID
END

GO
