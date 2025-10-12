USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDistrictListProvinceID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Johan Koster
-- Create date: 2015-08-03
-- Description:	Selects a list of all MD for selected ProvinceID
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDistrictListProvinceID]
	@ProvinceID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
	      [DistrictID]
	     ,[Name]
	FROM [dbo].[MDDistrict] WITH (NOLOCK)
	WHERE
		[ProvinceID] = @ProvinceID
		AND [IsActive] = 1
		AND [EffectiveDate] < GETDATE()
	ORDER BY
		[Name];
END


GO
