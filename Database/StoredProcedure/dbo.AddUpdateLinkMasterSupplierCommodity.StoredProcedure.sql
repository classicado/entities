USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierCommodity]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterSupplierCommodity
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierCommodity]
(
    @MasterSupplierIdentificationID int,
    @MasterCommodityID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkMasterSupplierCommodity] WITH(NOLOCK) WHERE [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID AND [MasterCommodityID] = @MasterCommodityID)
	BEGIN
		INSERT INTO [dbo].[LinkMasterSupplierCommodity]
		(
			[MasterSupplierIdentificationID],
			[MasterCommodityID]    
		)
		VALUES
		(
			@MasterSupplierIdentificationID,
			@MasterCommodityID
		)
	END
END

GO
