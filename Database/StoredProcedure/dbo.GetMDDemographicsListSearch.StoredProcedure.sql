USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDemographicsListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDDemographics for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDemographicsListSearch]
	@SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
         [DemographicsID]
		,[Code]
        ,[Name]
		,[EventCode]
        ,[AgeFrom]
        ,[AgeTo]
    FROM
        [dbo].[MDDemographics] WITH (NOLOCK)
    WHERE
        ([Name] LIKE '%' + @SearchValue + '%' ) 
		AND [IsActive] = 1
		AND [EffectiveDate] < GETDATE()
    ORDER BY
        [Name];
END



GO
