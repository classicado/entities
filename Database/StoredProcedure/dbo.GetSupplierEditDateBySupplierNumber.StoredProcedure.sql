USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierEditDateBySupplierNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date: 19/07/2019
-- Description:	Get Supplier EditDate  By SupplierNumber 
-- Usage:		EXEC dbo.[GetSupplierEditDateBySupplierNumber] 'MAAA0000001';
-- =============================================
CREATE PROC [dbo].[GetSupplierEditDateBySupplierNumber]
    @SupplierNumber VARCHAR(50)
AS
BEGIN
	SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

	SELECT EditDate
	FROM
		[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
	WHERE
		[SupplierNumber] = @SupplierNumber;
END
GO
