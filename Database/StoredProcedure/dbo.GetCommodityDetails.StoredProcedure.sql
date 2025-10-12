USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestCommodity
-- USAGE EXEC [dbo].[GetCommodityDetails] 0, 9
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityDetails]
(
    @RequestCommodityID int,
	@MasterCommodityID int
)
AS
BEGIN
	SET NOCOUNT ON;

	IF @RequestCommodityID = 0 AND @MasterCommodityID > 0
		BEGIN
			SELECT
				0 RequestCommodityID,
				ISNULL([MasterCommodityID],0) MasterCommodityID,
				[Name],
				[Description],
				[CreatedUserID],
				[CreatedDate],
				[EditUserID],
				[EditDate],
				[IsActive],
				ISNULL([NationWide],CAST(0 AS BIT)) NationWide,
				ISNULL([ProvinceWide],CAST(0 AS BIT)) ProvinceWide,
				(SELECT COUNT(ProvinceID) FROM MasterCommodityProvince WHERE MasterCommodityID = @MasterCommodityID) ProvinceCount,
				(SELECT COUNT(WardID) FROM MasterCommodityLocation WHERE MasterCommodityID = @MasterCommodityID) LocationCount,
				'1900-01-01 00:00:00' AS [SubmitDate]
			FROM
				[MasterCommodity] WITH(NOLOCK)
			WHERE
				[MasterCommodityID] = @MasterCommodityID
			ORDER BY [Name]
		END
	ELSE 
		BEGIN
			SELECT
				[RequestCommodityID],
				ISNULL([MasterCommodityID],0) MasterCommodityID,
				[Name],
				[Description],
				[CreatedUserID],
				[CreatedDate],
				[EditUserID],
				[EditDate],
				[IsActive],
				ISNULL([NationWide],CAST(0 AS BIT)) NationWide,
				ISNULL([ProvinceWide],CAST(0 AS BIT)) ProvinceWide,
				(SELECT COUNT(ProvinceID) FROM RequestCommodityProvince WHERE RequestCommodityID = @RequestCommodityID) ProvinceCount,
				(SELECT COUNT(WardID) FROM RequestCommodityLocation WHERE RequestCommodityID = @RequestCommodityID) LocationCount,
				ISNULL([SubmitDate], '1900/01/01') [SubmitDate]          
			FROM
				[RequestCommodity] WITH(NOLOCK)
			WHERE
				[RequestCommodityID] = @RequestCommodityID
			ORDER BY [Name]
		END	
END

GO
