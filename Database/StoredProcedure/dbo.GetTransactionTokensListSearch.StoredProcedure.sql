USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTransactionTokensListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all TransactionTokens for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetTransactionTokensListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        TransactionTokenID,
		UserID,
        TransactionTokenTypeID,
        Token,
        TokenCreatedDateTime,
        TokenExpireDateTime
        
	FROM
        TransactionTokens WITH(NOLOCK)
END

GO
