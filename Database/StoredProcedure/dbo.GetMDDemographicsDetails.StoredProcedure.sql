USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDemographicsDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDDemographics
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDemographicsDetails] 
	@DemographicsID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [DemographicsID]
           ,[Name]
           ,[Code]
           ,[IsActive]
		   ,[EventCode]
           ,[AgeFrom]
           ,[AgeTo]
        FROM
            [dbo].[MDDemographics] WITH (NOLOCK)
        WHERE
            [DemographicsID] = @DemographicsID
		ORDER BY Name;
    END



GO
