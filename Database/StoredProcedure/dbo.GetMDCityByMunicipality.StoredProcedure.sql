USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCityByMunicipality]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Johan Koster
-- Create date:
-- Description:	Selects a list of all MDCity by Municipality
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCityByMunicipality]
	@MunicipalityID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [CityID]
	   ,[Name]
	FROM
        [dbo].[MDCity] WITH(NOLOCK)	
	WHERE
		MunicipalityID = @MunicipalityID
	ORDER BY [Name];
END


GO
