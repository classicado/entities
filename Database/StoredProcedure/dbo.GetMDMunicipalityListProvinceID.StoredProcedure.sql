USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDMunicipalityListProvinceID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Wickus Odendaal
-- Create date:2015-05-15
-- Description:	Selects a list of all MDMunicipality for selected ProvinceID
-- =============================================
CREATE PROCEDURE [dbo].[GetMDMunicipalityListProvinceID]
	@DistrictID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
	      [MunicipalityID]
	     ,[Name]
	FROM [dbo].[MDMunicipality] WITH (NOLOCK)
	WHERE
		[DistrictID] = @DistrictID
		AND [IsActive] = 1
		AND [EffectiveDate] < GETDATE()
	ORDER BY
		[Name];
END


GO
