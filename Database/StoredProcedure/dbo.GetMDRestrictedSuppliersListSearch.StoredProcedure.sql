USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRestrictedSuppliersListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDRestrictedSuppliers for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRestrictedSuppliersListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [RestrictedSupplierID],
        [Name],
        [Code],
        [IdentificationNumber],
        [Reason],
        [PeriodFrom],
        [PeriodTo],
        [AuthorisedBy],
        [IsActive],
        [EffectiveDate]
        
	FROM
        [MDRestrictedSuppliers] WITH(NOLOCK)
	WHERE
		(
			[IdentificationNumber] Like '%' + @SearchValue + '%'
		)
	ORDER BY
		[IdentificationNumber]
END

GO
