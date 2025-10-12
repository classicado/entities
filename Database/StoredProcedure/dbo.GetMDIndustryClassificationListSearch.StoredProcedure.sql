USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDIndustryClassificationListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-07-15
-- Description:	Selects a list of all MDIndustryClassification for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDIndustryClassificationListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
        [IndustryClassificationID]
        ,[Code]
        ,[Name]
        ,[IsActive]
    FROM
        [MDIndustryClassification] WITH(NOLOCK)
    WHERE
        ([Name] LIKE '%' + @SearchValue + '%')
    ORDER BY
        [Name];
END
GO
