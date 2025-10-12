USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestCommodityProvince]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestCommodityProvince
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestCommodityProvince]
    @RequestCommodityProvinceID int,
    @RequestCommodityID int,
    @ProvinceID int,
	@RequestCommodityProvinceIDOUT INT OUT    
AS
BEGIN
	SET NOCOUNT ON;

         --Check to insert
    IF(@RequestCommodityProvinceID = 0)
		BEGIN
			INSERT INTO [dbo].[RequestCommodityProvince]
			(
				[RequestCommodityID],
				[ProvinceID]
			)
			VALUES
			(
				@RequestCommodityID,
				@ProvinceID
			)

			SET @RequestCommodityProvinceIDOUT = SCOPE_IDENTITY();
		END
	ELSE
		BEGIN
			UPDATE [dbo].[RequestCommodityProvince]
			SET
				[RequestCommodityID] = @RequestCommodityID,
				[ProvinceID] = @ProvinceID
			WHERE
				[RequestCommodityProvinceID] = @RequestCommodityProvinceID
								
			SET @RequestCommodityProvinceIDOUT = @RequestCommodityProvinceID
		END
END

GO
