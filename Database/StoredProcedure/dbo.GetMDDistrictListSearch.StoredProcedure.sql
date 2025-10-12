USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDistrictListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date:  2015-08-03
-- Description:	Selects a list of all MDDistrict for the search criteria
-- Usage:		EXEC [dbo].[GetMDDistrictListSearch] '';
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDistrictListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
         [DistrictID]
        ,[Name]
        ,[Code]
        ,[IsActive]
        ,[EffectiveDate]
        ,[ProvinceID]
    FROM
        [dbo].[MDDistrict] WITH(NOLOCK)
    WHERE
		[IsActive] = 1 
		AND [EffectiveDate] <= GETDATE()
        AND ([Name] LIKE '%' + @SearchValue + '%') 
    ORDER BY
        [Name];
END

GO
