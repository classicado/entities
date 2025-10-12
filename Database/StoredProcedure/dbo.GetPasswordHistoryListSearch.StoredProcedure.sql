USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetPasswordHistoryListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all PasswordHistory for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetPasswordHistoryListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        PasswordHistoryID,
		UserID,
        Password,
        CreateDate
        
	FROM
        PasswordHistory  WITH(NOLOCK)
END

GO
