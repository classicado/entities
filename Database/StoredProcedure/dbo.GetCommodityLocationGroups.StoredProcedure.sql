USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityLocationGroups]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- Usage exec [dbo].[GetCommodityLocationGroups] 1, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityLocationGroups]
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
					mdp.ProvinceID,
					mdp.Name ProvinceName,
					mdd.DistrictID,
					mdd.Name DistrictName,
					COUNT(DISTINCT mdm.MunicipalityID) MunicipalityCount,
					COUNT(DISTINCT mdc.CityID) CityCount,
					COUNT(DISTINCT mds.SuburbID) SuburbCount,
					COUNT(DISTINCT mdw.WardID) WardCount,
					CAST(0 AS BIT) CanDelete
				FROM MasterCommodityLocation cl WITH (NOLOCK)
				JOIN MasterCommodity c WITH (NOLOCK) ON c.MasterCommodityID = cl.MasterCommodityID AND c.MasterCommodityID = @MasterCommodityID
				JOIN MDWard mdw WITH (NOLOCK) ON mdw.WardID = cl.WardID
				JOIN MDSuburb mds WITH (NOLOCK) ON mds.SuburbID = mdw.SuburbID
				JOIN MDCity mdc WITH (NOLOCK) ON mdc.CityID = mds.CityID
				JOIN MDMunicipality mdm WITH (NOLOCK) ON mdm.MunicipalityID = mdc.MunicipalityID
				JOIN MDDistrict mdd WITH (NOLOCK) ON mdd.DistrictID = mdm.DistrictID
				JOIN MDProvince mdp WITH (NOLOCK) ON mdp.ProvinceID = mdd.ProvinceID
				GROUP BY mdp.ProvinceID, mdp.Name, mdd.DistrictID, mdd.Name
				ORDER BY ProvinceName
			END
		ELSE
			BEGIN
				SELECT 
					mdp.ProvinceID,
					mdp.Name ProvinceName,
					mdd.DistrictID,
					mdd.Name DistrictName,
					COUNT(DISTINCT mdm.MunicipalityID) MunicipalityCount,
					COUNT(DISTINCT mdc.CityID) CityCount,
					COUNT(DISTINCT mds.SuburbID) SuburbCount,
					COUNT(DISTINCT mdw.WardID) WardCount,
					CAST(1 AS BIT) CanDelete
				FROM RequestCommodityLocation cl WITH (NOLOCK)
				JOIN RequestCommodity c WITH (NOLOCK) ON c.RequestCommodityID = cl.RequestCommodityID AND c.RequestCommodityID = @RequestCommodityID
				JOIN MDWard mdw WITH (NOLOCK) ON mdw.WardID = cl.WardID
				JOIN MDSuburb mds WITH (NOLOCK) ON mds.SuburbID = mdw.SuburbID
				JOIN MDCity mdc WITH (NOLOCK) ON mdc.CityID = mds.CityID
				JOIN MDMunicipality mdm WITH (NOLOCK) ON mdm.MunicipalityID = mdc.MunicipalityID
				JOIN MDDistrict mdd WITH (NOLOCK) ON mdd.DistrictID = mdm.DistrictID
				JOIN MDProvince mdp WITH (NOLOCK) ON mdp.ProvinceID = mdd.ProvinceID
				GROUP BY mdp.ProvinceID, mdp.Name, mdd.DistrictID, mdd.Name
				ORDER BY ProvinceName
			END
    END

GO
