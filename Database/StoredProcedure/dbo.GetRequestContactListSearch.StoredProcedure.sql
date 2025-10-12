USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestContactListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestContact for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestContactListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        RequestContactID,
		IsPreferred,
        Name,
        Surname,
        EmailAddress,
        TelephoneNumber,
        CellphoneNumber,
        FaxNumber,
        PreferredCommunicationMethodID,
		PreferCellphone,
		PreferEmail,
		PreferTelephone,
		PreferFax,
		PreferPostal,
		PreferSMS,
        TollFreeNumber,
        WebsiteAddress,
        CreatedUserID,
        CreatedDate,
        EditUserID,
        EditDate
        
	FROM
        RequestContact WITH(NOLOCK)
	WHERE
		(
			EmailAddress Like '%' + @SearchValue + '%'
		)
	ORDER BY
		Name
END

GO
