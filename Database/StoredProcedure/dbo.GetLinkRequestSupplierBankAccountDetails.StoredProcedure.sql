USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierBankAccountDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSupplierBankAccount
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierBankAccountDetails]
    @RequestSupplierIdentificationID INT
   ,@RequestBankAccountID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [RequestSupplierIdentificationID]
           ,[RequestBankAccountID]
        FROM
            [dbo].[LinkRequestSupplierBankAccount] WITH(NOLOCK)
        WHERE
            [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
            AND [RequestBankAccountID] = @RequestBankAccountID;
    END

GO
