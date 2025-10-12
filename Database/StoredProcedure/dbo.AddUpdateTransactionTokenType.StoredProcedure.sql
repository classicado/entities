USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateTransactionTokenType]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a TransactionTokenType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateTransactionTokenType]
(
@TransactionTokenTypeID int,
@Name varchar(100),
@EventCode varchar(500),
@TransactionTokenTypeIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@TransactionTokenTypeID = 0)
BEGIN

INSERT INTO [dbo].[TransactionTokenType]
(
    [Name],
    [EventCode]
    
)
VALUES
(
    @Name,
    @EventCode
    
)

SET @TransactionTokenTypeIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[TransactionTokenType]
SET
    [Name] = @Name,
    [EventCode] = @EventCode
    
WHERE
    TransactionTokenTypeID = @TransactionTokenTypeID

SET @TransactionTokenTypeIDOut = @TransactionTokenTypeID
END
END

GO
