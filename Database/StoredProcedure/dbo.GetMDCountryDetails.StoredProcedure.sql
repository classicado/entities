USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCountryDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDCountry
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCountryDetails] 
	@CountryID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [CountryID]
           ,[Name]
           ,[Code]
           ,[IsActive]
		 ,[EffectiveDate]
		 ,[CIPCName]
		 ,[CIPCCode]
        FROM
            [dbo].[MDCountry]  WITH (NOLOCK)
        WHERE
            [CountryID] = @CountryID
		ORDER BY [Name];
    END
GO
