USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDGovernmentEmployeeSystemSourceDetailsByEventCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDGovernmentEmployeeSystemSource
-- =============================================
CREATE PROCEDURE [dbo].[GetMDGovernmentEmployeeSystemSourceDetailsByEventCode]
(
    @EventCode Varchar(500)
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [MDGovernmentEmployeeSystemSourceID],
        [Code],
        [EventCode],
        [Name],
        [EffectiveDate],
        [IsActive]
        
	FROM
        [MDGovernmentEmployeeSystemSource]
	WHERE
		[EventCode] = @EventCode
        
END
GO
