USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetSupplierBank]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-10-26
-- Description:	Get Suppliers for linked user for support tool
-- Usage:		EXEC dbo.[SPTGetSupplierBank] 'RAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[SPTGetSupplierBank]
    @SupplierNumber VARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    DECLARE @SupplierIndicator VARCHAR(1);
    SET @SupplierIndicator = LEFT(@SupplierNumber, 1);
  
    IF (@SupplierIndicator) = 'R'
        BEGIN
            DECLARE @RequestSupplierIdentificationID INT;
			SET @RequestSupplierIdentificationID = (SELECT [RequestSupplierIdentificationID] FROM [dbo].[RequestSupplierIdentification] WHERE [SupplierRequestNumber] = @SupplierNumber);
		
            SELECT
                J.[BankName]
               ,J.[BranchName]
               ,J.[AccountNumber]
            FROM
                [dbo].[LinkRequestSupplierBankAccount] I
            INNER JOIN [dbo].[RequestBankAccount] J ON J.[RequestBankAccountID] = I.[RequestBankAccountID]
                                                       AND J.[IsPreferredAccount] = 1
            WHERE
                I.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
        END
    IF (@SupplierIndicator) = 'M'
        BEGIN
            DECLARE @MasterSupplierIdentificationID INT;
            SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WHERE [SupplierNumber] = @SupplierNumber);

            SELECT
                J.[BankName]
               ,J.[BranchName]
               ,J.[AccountNumber]
            FROM
                [dbo].[LinkMasterBankAccount] I WITH (NOLOCK)
            INNER JOIN [dbo].[MasterBankAccount] J WITH (NOLOCK) ON J.[MasterBankAccountID] = I.[MasterBankAccountID]
                                                          AND J.[IsPreferredAccount] = 1
            WHERE
                I.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
        END
END
GO
