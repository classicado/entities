USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierSearchViewContactDetailsLogListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all SupplierSearchViewContactDetailsLog for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierSearchViewContactDetailsLogListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [SupplierSearchViewContactDetailsLogID],
        [ViewerUserID],
        [ViewerOosID],
        [ViewedSupplierNumber],
        [PreferedContactName],
        [PreferedContactSurname],
        [PreferedContactEmail],
        [PreferedContactCellphone],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
        [Deleted]
        
	FROM
        [SupplierSearchViewContactDetailsLog]
	WHERE
		(
			SupplierSearchViewContactDetailsLogID Like '%' + @SearchValue + '%'
		)
	ORDER BY
		SupplierSearchViewContactDetailsLogID
END
GO
