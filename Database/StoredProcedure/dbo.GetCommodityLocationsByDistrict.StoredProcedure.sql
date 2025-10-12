USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityLocationsByDistrict]    Script Date: 2025-10-12 12:09:42 PM ******/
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
CREATE PROCEDURE [dbo].[GetCommodityLocationsByDistrict]
    (
     @RequestCommodityID INT
    ,@MasterCommodityID INT
	,@DistrictID INT
    )
AS
    BEGIN
        SET NOCOUNT ON;
	
        IF @RequestCommodityID = 0 AND @MasterCommodityID > 0
			BEGIN
				SELECT 
					CAST(0 AS Bigint) RequestCommodityLocationID,
					cl.MasterCommodityLocationID,
					cl.DistrictID,
					cl.WardID,
					w.WardCode,
					w.Code WardNumber,
					s.Name SuburbName,
					s.Code SuburbCode,
					mdc.Name CityName,
					mdc.Code CityCode,
					m.Code MunicipalityCode,
					m.Name MunicipalityName,
					d.Code DistrictCode,
					d.Name DistrictName,
					p.Code ProvinceCode,
					p.Name ProvinceName
				FROM MasterCommodityLocation cl WITH (NOLOCK)
				JOIN MasterCommodity c WITH (NOLOCK) ON c.MasterCommodityID = cl.MasterCommodityID AND c.MasterCommodityID = @MasterCommodityID				
				JOIN MDWard w WITH (NOLOCK) ON w.WardID = cl.WardID
				JOIN MDSuburb s WITH (NOLOCK) ON s.SuburbID = w.SuburbID
				JOIN MDCity mdc WITH (NOLOCK) ON mdc.CityID = s.CityID
				JOIN MDMunicipality m WITH (NOLOCK) ON m.MunicipalityID = mdc.MunicipalityID
				JOIN MDDistrict d WITH (NOLOCK) ON d.DistrictID = m.DistrictID
				JOIN MDProvince p WITH (NOLOCK) ON p.ProvinceID = D.ProvinceID
				WHERE d.DistrictID = @DistrictID
			END
		ELSE
			BEGIN
				SELECT 
					cl.RequestCommodityLocationID,
					CAST(0 AS Bigint) MasterCommodityLocationID,
					cl.DistrictID,
					cl.WardID,
					w.WardCode,
					w.Code WardNumber,
					s.Name SuburbName,
					s.Code SuburbCode,
					mdc.Name CityName,
					mdc.Code CityCode,
					m.Code MunicipalityCode,
					m.Name MunicipalityName,
					d.Code DistrictCode,
					d.Name DistrictName,
					p.Code ProvinceCode,
					p.Name ProvinceName
				FROM RequestCommodityLocation cl WITH (NOLOCK)
				JOIN RequestCommodity c WITH (NOLOCK) ON c.RequestCommodityID = cl.RequestCommodityID AND c.RequestCommodityID = @RequestCommodityID				
				JOIN MDWard w WITH (NOLOCK) ON w.WardID = cl.WardID
				JOIN MDSuburb s WITH (NOLOCK) ON s.SuburbID = w.SuburbID
				JOIN MDCity mdc WITH (NOLOCK) ON mdc.CityID = s.CityID
				JOIN MDMunicipality m WITH (NOLOCK) ON m.MunicipalityID = mdc.MunicipalityID
				JOIN MDDistrict d WITH (NOLOCK) ON d.DistrictID = m.DistrictID
				JOIN MDProvince p WITH (NOLOCK) ON p.ProvinceID = D.ProvinceID
				WHERE d.DistrictID = @DistrictID
			END
    END

GO
