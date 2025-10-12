USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDProvinceDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDProvince
-- =============================================
CREATE PROCEDURE [dbo].[GetMDProvinceDetails] 
	@ProvinceID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [ProvinceID]
        ,[CountryID]
        ,[Name]
        ,[Code]
        ,[IsActive]
        ,[EffectiveDate]
		,[SupportEmail]
    FROM
        [dbo].[MDProvince]  WITH (NOLOCK)
    WHERE
        [ProvinceID] = @ProvinceID
	ORDER BY [Name];
END


GO
