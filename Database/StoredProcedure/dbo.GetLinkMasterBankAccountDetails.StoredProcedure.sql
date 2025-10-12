USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterBankAccountDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Stored Procedure
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-12
-- Description:	Selects the details for the specified LinkMasterBankAccount
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterBankAccountDetails]
    @MasterBankAccountID INT
   ,@MasterSupplierIdentificationID
 INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MasterBankAccountID]
        ,[MasterSupplierIdentificationID]
    FROM
        [dbo].[LinkMasterBankAccount] WITH(NOLOCK)
    WHERE
        [MasterBankAccountID] = @MasterBankAccountID AND
        [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
END

GO
