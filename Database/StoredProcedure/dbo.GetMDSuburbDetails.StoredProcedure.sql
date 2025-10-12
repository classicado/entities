USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSuburbDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDSuburb
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSuburbDetails] 
	@SuburbID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [SuburbID]
        ,[CityID]
        ,[Name]
        ,[Code]
        ,[IsActive]
        ,[EffectiveDate]
    FROM
        [dbo].[MDSuburb] WITH(NOLOCK)
    WHERE
        [SuburbID] = @SuburbID
END

GO
