USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCellNetworksListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDCellNetworks for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCellNetworksListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
        [NetworkID]
        ,[Description]
        ,[NetworkCode]
        ,[EventCode]
        ,[CountryID]
    FROM
        [dbo].[MDCellNetworks] WITH (NOLOCK)
    WHERE
        ([Description] LIKE '%' + @SearchValue + '%')
    ORDER BY
        [NetworkCode];
END

GO
