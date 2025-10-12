USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestCommodityGroupItem]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestCommodityGroup
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestCommodityGroupItem]
(
    @RequestCommodityGroupItemID Bigint,
    @RequestCommodityGroupID int,
    @CommodityID int,
    @RequestCommodityGroupItemIDOUT Bigint OUT
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RequestCommodityGroupItemID = 0)
	BEGIN

	INSERT INTO [dbo].[RequestCommodityGroupItem]
	(
		[RequestCommodityGroupID],
		[CommodityID]  
	)
	VALUES
	(
		@RequestCommodityGroupID,
		@CommodityID 
	)

	SET @RequestCommodityGroupItemIDOUT = SCOPE_IDENTITY()

	END
ELSE
	BEGIN

	UPDATE [dbo].[RequestCommodityGroupItem]
	SET
		[RequestCommodityGroupID] = @RequestCommodityGroupID,
		[CommodityID] = @CommodityID
    
	WHERE
		[RequestCommodityGroupItemID] = @RequestCommodityGroupItemID
	END
END

GO
