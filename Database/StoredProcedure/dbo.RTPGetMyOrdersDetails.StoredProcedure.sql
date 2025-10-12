USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RTPGetMyOrdersDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2016-12-01
-- Description:	Gets supplier order details
-- =============================================
CREATE PROCEDURE [dbo].[RTPGetMyOrdersDetails](@Token VARCHAR(36), @OrderStatus VARCHAR(50) = '*')
AS
     BEGIN
         DECLARE @UserID INT= dbo.fn_ValidateSession(@Token);
         IF @UserID > 0
             BEGIN
                 IF @OrderStatus = '*'
                     BEGIN
                         SET NOCOUNT ON;
                         SELECT mso.MasterSupplierOrderID,
                                mso.MasterSupplierIdentificationID,
                                mso.OrderNumber,
                                mso.SupplierNumber,
						  ISNULL(mso.OrderStatusID, 0) [OrderStatusID],
                                mdgov.Name AS [OrganOfState],
                                mso.GovernmentTypeID [OrganOfStateID],
                                mdos.Name AS [OrderStatus],
                                mso.EnquiryName,
                                mso.EnquiryTelephone,
                                mso.DeliveryAddressStreet+', '+
						  mso.DeliveryAddressSuburb+', '+
						  mso.DeliveryAddressCity+', '+
						  mso.DeliveryAddressProvince+', '+
						  mso.DeliveryAddressCountry+', '+
						  mso.DeliveryAddressPostalCode AS [DeliveryAddress],
                                mso.OrderDate,
						  ISNULL(mso.ExpectedDeliveryDate, '1900-01-01') [ExpectedDeliveryDate],
                                mso.TotalOrderAmount
                         FROM dbo.LinkMasterSupplierUser lmsu WITH (NOLOCK)
                              INNER JOIN dbo.MasterSupplierIdentification msi WITH (NOLOCK) ON lmsu.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                              INNER JOIN dbo.MasterSupplierOrders mso WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = mso.MasterSupplierIdentificationID
                              INNER JOIN dbo.MDGovernmentType mdgov WITH (NOLOCK) ON mso.GovernmentTypeID = mdgov.GovernmentTypeID
                              LEFT JOIN dbo.MDOrderStatus mdos WITH (NOLOCK) ON mso.OrderStatusID = mdos.OrderStatusID
                         WHERE lmsu.UserID = @UserID
							   AND lmsu.IsActive = 1
                               AND msi.IsActive = 1;
                     END;
                 ELSE
                     BEGIN
                         SET NOCOUNT ON;
                         SELECT mso.MasterSupplierOrderID,
                                mso.MasterSupplierIdentificationID,
                                mso.OrderNumber,
                                mso.SupplierNumber,
						  ISNULL(mso.OrderStatusID, 0) [OrderStatusID],
                                mdgov.Name AS [OrganOfState],
                                mso.GovernmentTypeID [OrganOfStateID],
                                mdos.Name AS [OrderStatus],
                                mso.EnquiryName,
                                mso.EnquiryTelephone,
                                mso.DeliveryAddressStreet+', '+
						  mso.DeliveryAddressSuburb+', '+
						  mso.DeliveryAddressCity+', '+
						  mso.DeliveryAddressProvince+', '+
						  mso.DeliveryAddressCountry+', '+
						  mso.DeliveryAddressPostalCode AS [DeliveryAddress],
                                mso.OrderDate,
						  ISNULL(mso.ExpectedDeliveryDate, '1900-01-01') [ExpectedDeliveryDate],
                                mso.TotalOrderAmount
                         FROM dbo.LinkMasterSupplierUser lmsu WITH (NOLOCK)
                              INNER JOIN dbo.MasterSupplierIdentification msi WITH (NOLOCK) ON lmsu.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                              INNER JOIN dbo.MasterSupplierOrders mso WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = mso.MasterSupplierIdentificationID
                              INNER JOIN dbo.MDGovernmentType mdgov WITH (NOLOCK) ON mso.GovernmentTypeID = mdgov.GovernmentTypeID
                              LEFT JOIN dbo.MDOrderStatus mdos WITH (NOLOCK) ON mso.OrderStatusID = mdos.OrderStatusID
                         WHERE msi.IsActive = 1
                               AND lmsu.UserID = @UserID
							   AND lmsu.IsActive = 1
                               AND mdos.Name = @OrderStatus;
                     END;
             END;
     END;

GO
