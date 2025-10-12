USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityProvinces]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- Usage exec [dbo].[GetCommodityGroups] 4, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityProvinces]
    (
     @RequestCommodityID INT
    ,@MasterCommodityID INT
    )
AS
    BEGIN
        SET NOCOUNT ON;
	
        IF @RequestCommodityID = 0 AND @MasterCommodityID > 0
			BEGIN
				SELECT 
					0 RequestCommodityProvinceID,
					mcp.MasterCommodityProvinceID,
					p.ProvinceID,
					p.Name ProvinceName,
					p.Code ProvinceCode
				FROM MasterCommodityProvince mcp WITH (NOLOCK)
				JOIN MasterCommodity mc WITH (NOLOCK) ON mc.MasterCommodityID = mcp.MasterCommodityID AND mc.MasterCommodityID = @MasterCommodityID
				JOIN MDProvince p WITH (NOLOCK) ON p.ProvinceID = mcp.ProvinceID
				ORDER BY p.Name
			END
		ELSE
			BEGIN
				SELECT 
					rcp.RequestCommodityProvinceID,
					0 MasterCommodityProvinceID,
					p.ProvinceID,
					p.Name ProvinceName,
					p.Code ProvinceCode
				FROM RequestCommodityProvince rcp WITH (NOLOCK)
				JOIN RequestCommodity rc WITH (NOLOCK) ON rc.RequestCommodityID = rcp.RequestCommodityID AND rc.RequestCommodityID = @RequestCommodityID
				JOIN MDProvince p WITH (NOLOCK) ON p.ProvinceID = rcp.ProvinceID
				ORDER BY p.Name
			END
    END

GO
