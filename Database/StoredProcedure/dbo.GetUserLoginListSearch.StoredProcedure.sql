USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserLoginListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all UserLogin for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetUserLoginListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
		UserID,
        Token,
        TokenCreatedDateTime,
        TokenExpireDateTime
        
	FROM
        UserLogin WITH(NOLOCK)
END

GO
