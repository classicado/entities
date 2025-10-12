USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDGovernmentEmployeeSystemSourceListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDGovernmentEmployeeSystemSource for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDGovernmentEmployeeSystemSourceListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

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
		(
			[Name] Like '%' + @SearchValue + '%'
		)
	ORDER BY
		[Name]
END
GO
