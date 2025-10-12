USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterCommodityProvince]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MasterCommodityProvince
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterCommodityProvince]
    @MasterCommodityProvinceID int,
    @MasterCommodityID int,
    @ProvinceID int,
    @MasterCommodityProvinceIDOUT int OUT
AS
BEGIN
	SET NOCOUNT ON;

         --Check to insert
    IF(@MasterCommodityProvinceID = 0)
		BEGIN

			INSERT INTO [dbo].[MasterCommodityProvince]
			(
				[MasterCommodityID],
				[ProvinceID]
			)
			VALUES
			(
				@MasterCommodityID,
				@ProvinceID
			)

			SET @MasterCommodityProvinceIDOUT = SCOPE_IDENTITY();
		END
	ELSE
		BEGIN
			UPDATE [dbo].[MasterCommodityProvince]
			SET
				[MasterCommodityID] = @MasterCommodityID,
				[ProvinceID] = @ProvinceID
			WHERE
				[MasterCommodityProvinceID] = @MasterCommodityProvinceID
    
			SET @MasterCommodityProvinceIDOUT = @MasterCommodityProvinceID

		END
END

GO
