USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestCommodity]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestCommodity
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestCommodity]
(
    @RequestDetailID int,
    @RequestCommodityID int
)
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF NOT EXISTS(SELECT 1 FROM [LinkRequestCommodity] WITH(NOLOCK) WHERE [RequestCommodityID] = @RequestCommodityID AND [RequestDetailID] = @RequestDetailID)
		BEGIN
			INSERT INTO [dbo].[LinkRequestCommodity]
			(
				[RequestDetailID],
				[RequestCommodityID]    
			)
			VALUES
			(
				@RequestDetailID,
				@RequestCommodityID    
			)
		END
END

GO
