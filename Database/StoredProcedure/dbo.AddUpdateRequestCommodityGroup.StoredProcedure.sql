USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestCommodityGroup]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestCommodityGroup
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestCommodityGroup]
(
    @RequestCommodityGroupID int,
    @RequestCommodityID int,
    @SegmentID int,
    @RequestCommodityGroupIDOUT int OUT
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RequestCommodityGroupID = 0)
	BEGIN

	INSERT INTO [dbo].[RequestCommodityGroup]
	(
		[RequestCommodityID],
		[SegmentID]    
	)
	VALUES
	(
		@RequestCommodityID,
		@SegmentID    
	)

	SET @RequestCommodityGroupIDOUT = SCOPE_IDENTITY()

	END
ELSE
	BEGIN

	UPDATE [dbo].[RequestCommodityGroup]
	SET
		[RequestCommodityID] = @RequestCommodityID,
		[SegmentID] = @SegmentID
    
	WHERE
		[RequestCommodityGroupID] = @RequestCommodityGroupID
	END
END

GO
