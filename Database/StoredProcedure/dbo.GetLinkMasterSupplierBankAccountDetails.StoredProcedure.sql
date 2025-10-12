USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierBankAccountDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Stored Procedure
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkMasterSupplierBankAccount
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierBankAccountDetails]
    @MasterSupplierID INT
   ,@MasterBankAccountID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [MasterSupplierID]
           ,[MasterBankAccountID]
        FROM
            [dbo].[LinkMasterSupplierBankAccount] WITH ( NOLOCK )
        WHERE
            [MasterSupplierID] = @MasterSupplierID AND
            [MasterBankAccountID] = @MasterBankAccountID;
    END

GO
