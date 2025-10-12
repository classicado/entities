USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDGovernmentTypeListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDGovernmentType for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDGovernmentTypeListSearch]
	@SearchValue VARCHAR(500)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '');

	SELECT
		 [GovernmentTypeID]
		,[Name]
		,ISNULL([OoSIDNumber], '') AS [OoSIDNumber]
	FROM
        [dbo].[MDGovernmentType]  WITH (NOLOCK)
	WHERE
		([Name] Like '%' + @SearchValue + '%')
		AND [IsActive] = 1
		AND [EffectiveDate] < GETDATE()
	ORDER BY
		[Name];
END


GO
