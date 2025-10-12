USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteTransactionTokenType]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified TransactionTokenType
-- =============================================
CREATE PROCEDURE [dbo].[DeleteTransactionTokenType]
(
	@TransactionTokenTypeID int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM TransactionTokenType
    WHERE TransactionTokenTypeID = @TransactionTokenTypeID

END

GO
