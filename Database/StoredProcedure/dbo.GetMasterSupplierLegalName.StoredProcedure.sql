USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierLegalName]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/04/20
-- Description:	Selects the legal Name for the specified MasterSupplierDetail
-- Usage:		EXEC [dbo].[GetMasterSupplierLegalName] 2
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierLegalName]
    @MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
	   [MasterSupplierDetailID]
	   ,ISNULL([LegalName], '') [LegalName]
	   ,ISNULL([TradingName], '') [TradingName]
	   ,[SupplierClassificationID]
	   ,[SupplierSubClassificationID]
	   ,[IsListedOnStockExchange]
	   ,[IsOwnedByNaturalSAPerson]
        ,[IDTypeID]
	   ,[GovernmentTypeID]
	   ,[OoSIDNumber]
    FROM
        [MasterSupplierDetail] WITH(NOLOCK)
    WHERE
        [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
END
GO
