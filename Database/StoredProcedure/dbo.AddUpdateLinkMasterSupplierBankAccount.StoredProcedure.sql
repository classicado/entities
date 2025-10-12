USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterSupplierBankAccount
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierBankAccount]
	 @MasterSupplierID INT
	,@MasterBankAccountID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkMasterSupplierBankAccount] WITH(NOLOCK) WHERE [MasterSupplierID] = @MasterSupplierID AND [MasterBankAccountID] = @MasterBankAccountID)
        BEGIN
            INSERT INTO [dbo].[LinkMasterSupplierBankAccount]
				([MasterSupplierID]
				,[MasterBankAccountID])
            VALUES
                    (@MasterSupplierID
                    ,@MasterBankAccountID);
        END
END

GO
