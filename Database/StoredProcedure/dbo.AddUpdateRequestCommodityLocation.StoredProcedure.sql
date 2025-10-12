USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestCommodityLocation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestCommodityLocation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestCommodityLocation]
    @RequestCommodityLocationID Bigint,
    @RequestCommodityID int,
    @DistrictID int,
    @WardID int,
    @RequestCommodityLocationIDOUT Bigint OUT
AS
BEGIN
	SET NOCOUNT ON;

         --Check to insert
    IF(@RequestCommodityLocationID = 0)
		BEGIN
			INSERT INTO [dbo].[RequestCommodityLocation]
			(
				[RequestCommodityID],
				[DistrictID],
				[WardID]
			)
			VALUES
			(
				@RequestCommodityID,
				@DistrictID,
				@WardID
			)

			SET @RequestCommodityLocationIDOUT = SCOPE_IDENTITY();
		END
	ELSE
		BEGIN
			UPDATE [dbo].[RequestCommodityLocation]
			SET
				[RequestCommodityID] = @RequestCommodityID,
				[DistrictID] = @DistrictID,
				[WardID] = @WardID
			WHERE
				[RequestCommodityLocationID] = @RequestCommodityLocationID  
								
			SET @RequestCommodityLocationIDOUT = @RequestCommodityLocationID
		END
END

GO
