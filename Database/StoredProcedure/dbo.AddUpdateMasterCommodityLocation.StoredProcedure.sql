USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterCommodityLocation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MasterCommodityLocation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterCommodityLocation]
    @MasterCommodityLocationID Bigint,
    @MasterCommodityID int,
    @DistrictID int,
    @WardID int,
    @MasterCommodityLocationIDOUT Bigint OUT
AS
BEGIN
	SET NOCOUNT ON;

         --Check to insert
    IF(@MasterCommodityLocationID = 0)
		BEGIN
			INSERT INTO [dbo].[MasterCommodityLocation]
			(
				[MasterCommodityID],
				[DistrictID],
				[WardID]
			)
			VALUES
			(
				@MasterCommodityID,
				@DistrictID,
				@WardID
			)

			SET @MasterCommodityLocationIDOUT = SCOPE_IDENTITY();
		END
	ELSE
		BEGIN
			UPDATE [dbo].[MasterCommodityLocation]
			SET
				[MasterCommodityID] = @MasterCommodityID,
				[DistrictID] = @DistrictID,
				[WardID] = @WardID
			WHERE
				[MasterCommodityLocationID] = @MasterCommodityLocationID

			SET @MasterCommodityLocationIDOUT = @MasterCommodityLocationID
		END
END

GO
