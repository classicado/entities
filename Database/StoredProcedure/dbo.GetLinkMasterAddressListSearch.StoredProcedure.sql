USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterAddressListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all LinkMasterAddress for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterAddressListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [MasterAddressID],
        [MasterDetailID]        
	FROM
        [LinkMasterAddress] WITH(NOLOCK)
	WHERE
		(
			MasterAddressID Like '%' + @SearchValue + '%'
		)
	ORDER BY
		MasterAddressID
END

GO
