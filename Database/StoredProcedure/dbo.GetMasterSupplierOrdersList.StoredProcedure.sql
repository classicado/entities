USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierOrdersList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date: 2016-12-01
-- Description:	Get a list of all supplier orders link to the supplier user
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierOrdersList]
(
	@SupplierUserID INT = 0,
	@MasterSupplierIdentificationID INT = 0
)
AS
BEGIN

	CREATE TABLE #tmp_orders
	(
		UserID INT,
		MasterSupplierOrderID INT,
		MasterSupplierIdentificationID INT,
		SupplierNumber VARCHAR(11),
		OrderNumber VARCHAR(50),
		OrderStatusID INT,
		GovernmentTypeID INT,
		Name VARCHAR(200),
		EnquiryName VARCHAR(500),
		EnquiryTelephone VARCHAR(50),
		DeliveryDecription VARCHAR(500),
		DeliveryAddressStreet VARCHAR(50),
		DeliveryAddressSuburb VARCHAR(50),
		DeliveryAddressCity VARCHAR(50),
		DeliveryAddressProvince VARCHAR(50),
		DeliveryAddressCountry VARCHAR(50),
		DeliveryAddressPostalCode VARCHAR(4),
		OrderDate DATETIME,
		ExpectedDeliveryDate DATETIME,
		TotalOrderAmount DECIMAL (18,2)
	)

	INSERT INTO #tmp_orders
	SELECT 
		lmsu.UserID,
		mso.MasterSupplierOrderID,
		mso.MasterSupplierIdentificationID,
		mso.SupplierNumber,
		mso.OrderNumber,
		ISNULL(mso.OrderStatusID, 0) [OrderStatusID],
		mso.GovernmentTypeID,
		mdgt.Name,
		mso.EnquiryName,
		mso.EnquiryTelephone,
		mso.DeliveryDecription,
		mso.DeliveryAddressStreet,
		mso.DeliveryAddressSuburb,
		mso.DeliveryAddressCity,
		mso.DeliveryAddressProvince,
		mso.DeliveryAddressCountry,
		mso.DeliveryAddressPostalCode,
		mso.OrderDate,
		ISNULL(mso.ExpectedDeliveryDate, '1900-01-01') [ExpectedDeliveryDate],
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
				@MasterSupplierIdentificationID = 0 AND
				lmsu.UserID = @SupplierUserID
			)  OR
			(
				@MasterSupplierIdentificationID > 0 AND 
				msi.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND
				lmsu.UserID = @SupplierUserID
			)
		)
	AND lmsu.IsActive = 1
	AND msi.IsActive = 1	

	SELECT 
		o.UserID,
		o.MasterSupplierOrderID,
		o.MasterSupplierIdentificationID,
		o.SupplierNumber,
		o.OrderNumber,
		ISNULL(o.OrderStatusID, 0) [OrderStatusID],
		o.GovernmentTypeID,
		o.Name,
		o.EnquiryName,
		o.EnquiryTelephone,
		o.DeliveryDecription,
		o.DeliveryAddressStreet,
		o.DeliveryAddressSuburb,
		o.DeliveryAddressCity,
		o.DeliveryAddressProvince,
		o.DeliveryAddressCountry,
		o.DeliveryAddressPostalCode,
		o.OrderDate,
		ISNULL(o.ExpectedDeliveryDate, '1900-01-01') [ExpectedDeliveryDate],
		o.TotalOrderAmount
	FROM #tmp_orders o

	DROP TABLE #tmp_orders
END



GO
