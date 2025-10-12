USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGetOrdersByGovernemntType]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mpaleng Mosese
-- Create date: 30 March 2017
-- Description:	Get Mobile Supplier Order Amount By Government
-- =============================================
CREATE PROCEDURE [dbo].[MOBGetOrdersByGovernemntType] 
	@SupplierNumber VARCHAR(50) = 'MAAA0000331', 
	@MasterSupplierIdentificationID INT
AS
BEGIN
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	CREATE TABLE #tmp_orders
	(
		
		OrderNumber VARCHAR(50),		
		Name VARCHAR(50),		
		TotalOrderAmount DECIMAL (18,2)
	)

	INSERT INTO #tmp_orders
	SELECT		
		mso.OrderNumber,		
		mdgt.Name,		
		mso.TotalOrderAmount

	FROM dbo.LinkMasterSupplierUser lmsu
	INNER JOIN dbo.MasterSupplierIdentification msi 
		ON lmsu.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
	INNER JOIN dbo.MasterSupplierOrders mso 
		ON msi.MasterSupplierIdentificationID = mso.MasterSupplierIdentificationID
	INNER JOIN MDGovernmentType mdgt
		ON mdgt.GovernmentTypeID = mso.GovernmentTypeID
	WHERE 
		(
			(
				@MasterSupplierIdentificationID = 2205 AND
				msi.SupplierNumber = @SupplierNumber
			)  OR
			(
				@MasterSupplierIdentificationID > 0 AND 
				msi.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND
				msi.SupplierNumber = @SupplierNumber
			)
		)
	AND lmsu.IsActive = 1
	AND msi.IsActive = 1	

	SELECT 		
		o.OrderNumber,		
		o.Name,		
		o.TotalOrderAmount
	FROM #tmp_orders o

	DROP TABLE #tmp_orders
END

GO
