USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTransactionTokenTypeDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified TransactionTokenType
-- =============================================
CREATE PROCEDURE [dbo].[GetTransactionTokenTypeDetails]
(
	@TransactionTokenTypeID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        TransactionTokenTypeID,
        Name,
        EventCode
        
	FROM
        TransactionTokenType WITH(NOLOCK)
	WHERE
		TransactionTokenTypeID = @TransactionTokenTypeID
END

GO
