USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTransactionTokenTypeListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all TransactionTokenType for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetTransactionTokenTypeListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        TransactionTokenTypeID,
		Name,
        EventCode
        
	FROM
        TransactionTokenType WITH(NOLOCK)
	WHERE
		(
			Name Like '%' + @SearchValue + '%'
		)
	ORDER BY
		Name
END

GO
