USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBanksListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDBanks for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBanksListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [BankID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate],
        [DefaultBranchCode],
		ShortCode,
		RequiredMaxLenth     
	FROM
        [MDBanks]
	WHERE
		(
			[Name] Like '%' + @SearchValue + '%'
		)
		AND [IsActive] = 1
		AND GETDATE() > [EffectiveDate]
	ORDER BY
		[Name]
END

GO
