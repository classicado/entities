USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDMunicipalityDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDMunicipality
-- =============================================
CREATE PROCEDURE [dbo].[GetMDMunicipalityDetails]
	@MunicipalityID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		[MunicipalityID]
	   ,[DistrictID]
	   ,[Name]
	   ,[Code]
	   ,[IsActive]
	   ,[EffectiveDate]
	FROM
        [dbo].[MDMunicipality] WITH (NOLOCK)
	WHERE
		[MunicipalityID] = @MunicipalityID
END


GO
