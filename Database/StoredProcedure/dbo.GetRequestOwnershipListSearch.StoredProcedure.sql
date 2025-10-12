USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestOwnershipListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestOwnership for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestOwnershipListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
		RequestOwnershipID,
        IDTypeID,
        IDNumber,
        SAIDNumber,
        ForeignPassportNumber,
        CountryID,
        Name,
        Surname,
        DirectorTypeID,
        AppointmentDate,
        CreatedDate,
        EditUserID,
        EditDate
        
	FROM
        RequestOwnership WITH(NOLOCK)
	WHERE
		(
			Name Like '%' + @SearchValue + '%'
		)
	ORDER BY
		Name
END

GO
