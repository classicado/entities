USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Stored Procedure

-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Inserts or updates a LinkRequestBankAccount
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestBankAccount]
    @RequestBankAccountID INT
   ,@RequestDetailID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkRequestBankAccount] WITH(NOLOCK) WHERE [RequestBankAccountID] = @RequestBankAccountID AND [RequestDetailID] = @RequestDetailID)
        BEGIN
            INSERT INTO [dbo].[LinkRequestBankAccount]
				([RequestDetailID]
				,[RequestBankAccountID])

            VALUES
				(@RequestDetailID
				,@RequestBankAccountID);
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[LinkRequestBankAccount]
            SET
                 [RequestBankAccountID] = @RequestBankAccountID
                ,[RequestDetailID] = @RequestDetailID
            WHERE
                [RequestBankAccountID] = @RequestBankAccountID AND
                [RequestDetailID] = @RequestDetailID;
        END
END

GO
