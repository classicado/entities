USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestCommodityDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestCommodity
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestCommodityDetails]
(
    @RequestCommodityID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [RequestCommodityID],
		[MasterCommodityID],
        [Name],
        [Description],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
        [IsActive]
        
	FROM
        [RequestCommodity] WITH(NOLOCK)
	WHERE
		[RequestCommodityID] = @RequestCommodityID
END

GO
