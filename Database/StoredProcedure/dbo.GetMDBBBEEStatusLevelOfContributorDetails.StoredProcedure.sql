USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEEStatusLevelOfContributorDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBBBEEStatusLevelOfContributor
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEEStatusLevelOfContributorDetails]
    @BBBEEStatusLevelOfContributorID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [BBBEEStatusLevelOfContributorID]
        ,[Name]
        ,[Code]
        ,[IsActive]
        ,[EffectiveDate]
    FROM
        [dbo].[MDBBBEEStatusLevelOfContributor] WITH(NOLOCK)
    WHERE
        [BBBEEStatusLevelOfContributorID] = @BBBEEStatusLevelOfContributorID
	ORDER BY Name;
END


GO
