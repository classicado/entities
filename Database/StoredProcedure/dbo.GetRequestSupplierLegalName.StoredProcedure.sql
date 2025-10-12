USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierLegalName]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/04/20
-- Description:	Selects the legal Name for the specified RequestSupplierDetail
-- Usage:		EXEC [dbo].[GetRequestSupplierLegalName] 2
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSupplierLegalName]
    @SupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
		 A.[RequestSupplierDetailID]
        ,ISNULL(A.[LegalName], '') [LegalName]
        ,ISNULL(A.[TradingName], '') [TradingName]
		,[SupplierClassificationID]
		,[SupplierSubClassificationID]
		,[IsListedOnStockExchange]
		,[IsOwnedByNaturalSAPerson]
        ,[IDTypeID]
	   ,[GovernmentTypeID]
	   ,[OoSIDNumber]
    FROM
        [dbo].[RequestSupplierDetail] A WITH(NOLOCK)
    WHERE
        [RequestSupplierIdentificationID] = @SupplierIdentificationID;
END
GO
