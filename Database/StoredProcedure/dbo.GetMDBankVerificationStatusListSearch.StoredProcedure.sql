USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBankVerificationStatusListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDBankVerificationStatus for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBankVerificationStatusListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [BankVerificationStatusID],
        [Name],
        [Description],
        [IsActive],
        [EffectiveDate],
        [EventCode]
        
	FROM
        [MDBankVerificationStatus]
	WHERE
		(
			[Name] Like '%' + @SearchValue + '%'
			OR
			[Description] Like '%' + @SearchValue + '%'
		)
	ORDER BY
		[Name]
END

GO
