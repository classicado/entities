USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierDetailsOrderV2]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JEMAINE SHEZI
-- Create date: 2017-03-31
-- Description:	Get all supplier details by MasterSupplierNumber
-- USAGE exec [dbo].[[GetMasterSupplierDetailsOrderV2]] 'MAAA0000001' 'OR-024217'
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierDetailsOrderV2]
(
	@MasterSupplierNumber VARCHAR(50),
	@OrderNumber VARCHAR(50)
)
AS
BEGIN
	SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT top 1

		 t.Name as LegalName 
		,s.Name as 'OrderStatus'
		,ss.Name as 'SoruceSystem' 
		,o.MasterSupplierOrderID
		,o.MasterSupplierIdentificationID
		,o.SupplierNumber
		,o.OrderNumber
		,o.OrderStatusID
		,o.GovernmentTypeID
		,o.EnquiryName
		,o.EnquiryTelephone
		,o.DeliveryDecription
		,o.DeliveryAddressStreet
		,o.DeliveryAddressSuburb
		,o.DeliveryAddressCity
		,o.DeliveryAddressProvince
		,o.DeliveryAddressCountry
		,o.DeliveryAddressPostalCode
		,o.OrderDate
		,o.ExpectedDeliveryDate
		,o.TotalOrderAmount
		,o.CreatedDate
		,o.EditedDated
		,o.SourceSystemID
		,o.BusinessKey
		,o.PublicOrderUrl
	 
	FROM  MasterSupplierOrders o WITH(NOLOCK) 
	LEFT JOIN MDGovernmentType t on t.GovernmentTypeID = o.GovernmentTypeID 
	LEFT JOIN MDOrderStatus s WITH(NOLOCK) ON s.OrderStatusID = o.OrderStatusID
	LEFT JOIN MDSourceSystem ss WITH(NOLOCK) ON ss.SourceSystemID = o.SourceSystemID
	WHERE o.SupplierNumber = @MasterSupplierNumber
     and o.OrderNumber = @OrderNumber

END
GO
