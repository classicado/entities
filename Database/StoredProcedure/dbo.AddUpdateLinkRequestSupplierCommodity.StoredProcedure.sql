USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierCommodity]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierCommodity
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierCommodity]
(
    @RequestSupplierIdentificationID int,
    @RequestCommodityID int    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestSupplierCommodity] WITH(NOLOCK) WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID AND [RequestCommodityID] = @RequestCommodityID)
	BEGIN
		INSERT INTO [dbo].[LinkRequestSupplierCommodity]
		(
			[RequestSupplierIdentificationID],
			[RequestCommodityID]    
		)
		VALUES
		(
			@RequestSupplierIdentificationID,
			@RequestCommodityID    
		)
	END
END

GO
