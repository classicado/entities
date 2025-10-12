USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestBankAccountDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Selects the details for the specified LinkRequestBankAccount
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestBankAccountDetails]
    @RequestBankAccountID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestBankAccountID]
        ,[RequestDetailID]
    FROM
        [dbo].[LinkRequestBankAccount] WITH(NOLOCK)
    WHERE
        [RequestBankAccountID] = @RequestBankAccountID
END

GO
