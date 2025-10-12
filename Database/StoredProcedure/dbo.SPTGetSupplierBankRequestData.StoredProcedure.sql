USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetSupplierBankRequestData]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/* =============================================
Author:			Wickus Odendaal
Create date:	2015-12-14
Description:	Get Suppliers data for support reasons
Usage:			EXEC dbo.[SPTGetSupplierBankRequestData] 'MAAA0000001'
================================================*/
CREATE PROCEDURE [dbo].[SPTGetSupplierBankRequestData]
    @SupplierNumber VARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT
		 F.[AccountHolder]
		,F.[IsPreferredAccount]
		,F.[Title]
		,F.[Initials]
		,F.[FirstName]
		,F.[LastName]
		,F.[EditDate]
	FROM
		[dbo].[MasterSupplierIdentification] A
		INNER JOIN [dbo].[RequestSupplierIdentification] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
		INNER JOIN [dbo].[LinkRequestSupplierBankAccount] E ON [E].[RequestSupplierIdentificationID] = [B].[RequestSupplierIdentificationID]
		INNER JOIN [dbo].[RequestBankAccount] F ON [F].[RequestBankAccountID] = [E].[RequestBankAccountID]
	WHERE
		A.[SupplierNumber] = @SupplierNumber;
END
GO
