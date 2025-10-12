USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDProvinceListCountryID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-15
-- Description:	Get Province by Country ID
-- =============================================
CREATE PROCEDURE [dbo].[GetMDProvinceListCountryID]
	@CountryID INT
AS
BEGIN
	SET NOCOUNT ON;

	IF @CountryID = 0
		BEGIN
			SELECT @CountryID = mdc.CountryID
			FROM MDCountry mdc WITH (NOLOCK)
			WHERE mdc.Name = 'South Africa'
		END

	SELECT
	    [ProvinceID]
	   ,[Name]
	FROM [dbo].[MDProvince]  WITH (NOLOCK)
	WHERE
		[CountryID] = @CountryID
		AND [IsActive] = 1
		AND [EffectiveDate] < GETDATE()
	ORDER BY
		[Name]
END


GO
