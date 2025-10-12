USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetServiceControllersListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all ServiceControllers for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetServiceControllersListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        ServiceControllerID,
		ControllerName
        
	FROM
        ServiceControllers WITH(NOLOCK)
	WHERE
		(
			ControllerName Like '%' + @SearchValue + '%'
		)
	ORDER BY
		ControllerName
END

GO
