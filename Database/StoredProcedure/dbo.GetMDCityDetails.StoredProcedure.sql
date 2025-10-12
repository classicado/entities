USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCityDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDCity
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCityDetails] 
	@CityID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [CityID]
           ,[MunicipalityID]
           ,[Name]
           ,[Code]
           ,[IsActive]
           ,[EffectiveDate]
        FROM
            [dbo].[MDCity]  WITH (NOLOCK)
        WHERE
            [CityID] = @CityID;
    END


GO
