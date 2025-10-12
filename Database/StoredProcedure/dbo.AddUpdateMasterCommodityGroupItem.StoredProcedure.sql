USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterCommodityGroupItem]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestCommodityGroup
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterCommodityGroupItem]
(
    @MasterCommodityGroupItemID Bigint,
    @MasterCommodityGroupID int,
    @CommodityID int,
    @MasterCommodityGroupItemIDOUT Bigint OUT
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@MasterCommodityGroupItemID = 0)
	BEGIN

	INSERT INTO [dbo].[MasterCommodityGroupItem]
	(
		[MasterCommodityGroupID],
		[CommodityID]  
	)
	VALUES
	(
		@MasterCommodityGroupID,
		@CommodityID 
	)

	SET @MasterCommodityGroupItemIDOUT = SCOPE_IDENTITY()

	END
ELSE
	BEGIN

	UPDATE [dbo].[MasterCommodityGroupItem]
	SET
		[MasterCommodityGroupID] = @MasterCommodityGroupID,
		[CommodityID] = @CommodityID
    
	WHERE
		[MasterCommodityGroupItemID] = @MasterCommodityGroupItemID
	END
END

GO
