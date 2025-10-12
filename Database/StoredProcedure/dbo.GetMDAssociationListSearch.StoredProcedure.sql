USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDAssociationListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDAssociation for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDAssociationListSearch]
	@SearchValue Varchar(500)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '');

	SELECT
        [AssociationID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate]
	FROM
        [dbo].[MDAssociation] WITH(NOLOCK)
	WHERE
		([Name] Like '%' + @SearchValue + '%')
		AND [IsActive] =1
		AND [EffectiveDate] < GETDATE()
	ORDER BY
		[Name];
END

GO
