USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTransactionTokensDetailsByToken]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects the details for the specified TransactionTokens
-- =============================================
CREATE PROCEDURE [dbo].[GetTransactionTokensDetailsByToken]
(
	@Token UniqueIdentifier
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        TransactionTokenID,
        UserID,
        TransactionTokenTypeID,
        Token,
        TokenCreatedDateTime,
        TokenExpireDateTime
        
	FROM
        TransactionTokens WITH(NOLOCK)
	WHERE
		Token = @Token
END


GO
