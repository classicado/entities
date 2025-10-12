USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDemographicsDetailsByCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDDemographics
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDemographicsDetailsByCode]
(
    @EventCode Varchar(500)
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [DemographicsID],
        [Name],
        [Code],
        [EventCode],
        [IsActive],
        [EffectiveDate],
        [AgeFrom],
        [AgeTo]
	FROM
        [MDDemographics] WITH(NOLOCK)
	WHERE
		[EventCode] = @EventCode
        
END

GO
