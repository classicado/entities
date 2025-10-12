USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupplierInactiveReasonListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDSupplierInactiveReason for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSupplierInactiveReasonListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        SupplierInactiveReasonID,
		Name
        
	FROM
        MDSupplierInactiveReason WITH(NOLOCK)
	WHERE
		(
			Name Like '%' + @SearchValue + '%'
		)
	ORDER BY
		Name
END

GO
