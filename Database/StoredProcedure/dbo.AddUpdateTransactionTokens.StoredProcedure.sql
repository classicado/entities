USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateTransactionTokens]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a TransactionTokens
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateTransactionTokens]
(
@TransactionTokenID int,
@UserID int,
@TransactionTokenTypeID int,
@Token uniqueidentifier,
@TokenCreatedDateTime datetime,
@TokenExpireDateTime datetime,
@TransactionTokenIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@TransactionTokenID = 0)
BEGIN

INSERT INTO [dbo].[TransactionTokens]
(
    [UserID],
    [TransactionTokenTypeID],
    [Token],
    [TokenCreatedDateTime],
    [TokenExpireDateTime]
    
)
VALUES
(
    @UserID,
    @TransactionTokenTypeID,
    @Token,
    @TokenCreatedDateTime,
    @TokenExpireDateTime
    
)

SET @TransactionTokenIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[TransactionTokens]
SET
    [UserID] = @UserID,
    [TransactionTokenTypeID] = @TransactionTokenTypeID,
    [Token] = @Token,
    [TokenCreatedDateTime] = @TokenCreatedDateTime,
    [TokenExpireDateTime] = @TokenExpireDateTime
    
WHERE
    TransactionTokenID = @TransactionTokenID

SET @TransactionTokenIDOut = @TransactionTokenID
END
END

GO
