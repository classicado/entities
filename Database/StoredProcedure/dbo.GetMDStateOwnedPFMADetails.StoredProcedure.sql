USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDStateOwnedPFMADetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDStateOwnedPFMA
-- =============================================
CREATE PROCEDURE [dbo].[GetMDStateOwnedPFMADetails]
    @StateOwnedPFMAID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [StateOwnedPFMAID]
        ,[ProvinceID]
        ,[Name]
        ,[Code]
        ,[PFMASchedule]
        ,[IsActive]
        ,[EffectiveDate]
    FROM
        [dbo].[MDStateOwnedPFMA] WITH(NOLOCK)
    WHERE
        [StateOwnedPFMAID] = @StateOwnedPFMAID
	ORDER BY [Name];
END

GO
