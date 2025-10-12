USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterCommodityGroup]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MasterCommodityGroup
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterCommodityGroup]
(
    @MasterCommodityGroupID int,
    @MasterCommodityID int,
	@SegmentID int,
    @MasterCommodityGroupIDOUT int OUT
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@MasterCommodityGroupID = 0)
	BEGIN
		INSERT INTO [dbo].[MasterCommodityGroup]
		(
			[MasterCommodityID],
			[SegmentID]    
		)
		VALUES
		(
			@MasterCommodityID,
			@SegmentID  
		)

		SET @MasterCommodityGroupIDOUT = SCOPE_IDENTITY()
	END
ELSE
	BEGIN
		UPDATE [dbo].[MasterCommodityGroup]
		SET
			[MasterCommodityID] = @MasterCommodityID,
			[SegmentID] = @SegmentID    
		WHERE
			[MasterCommodityGroupID] = @MasterCommodityGroupID
	END
END

GO
