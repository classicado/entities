USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDistrictDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-08-03
-- Description:	Selects the details for the specified MDDistrict
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDistrictDetails] 
	@DistrictID INT
AS
BEGIN
    SET NOCOUNT ON;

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
        [DistrictID] = @DistrictID
	ORDER BY [Name];
END

GO
