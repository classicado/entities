USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDIndustryClassificationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDIndustryClassification
-- =============================================
CREATE PROCEDURE [dbo].[GetMDIndustryClassificationDetails]
    @IndustryClassificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [IndustryClassificationID]
        ,[Code]
        ,[Name]
        ,[IsActive]
    FROM
        [MDIndustryClassification] WITH(NOLOCK)
    WHERE
        [IndustryClassificationID] = @IndustryClassificationID
	ORDER BY [Name];
END
GO
