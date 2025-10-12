USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RTPGetMyOrdersSupplierStatusCount]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2016-12-01
-- Description:	Gets each supplier linked to the user and returns its status count
-- =============================================
CREATE PROCEDURE [dbo].[RTPGetMyOrdersSupplierStatusCount](@Token VARCHAR(36))
AS
     BEGIN
         DECLARE @UserID INT= dbo.fn_ValidateSession(@Token);
         IF @UserID > 0
             BEGIN
                 SET NOCOUNT ON;
                 SELECT DISTINCT
                        mso.SupplierNumber,
                        ISNULL(
                              (
                                  SELECT COUNT(mso2.MasterSupplierOrderID)
                                  FROM dbo.MasterSupplierOrders mso2 WITH (NOLOCK)
                                  WHERE mso2.OrderStatusID = 1
                                        AND mso2.SupplierNumber = mso.SupplierNumber
                                  GROUP BY mso2.SupplierNumber
                                  HAVING COUNT(mso2.MasterSupplierOrderID) > 0
                              ), 0) AS [Active],
                        ISNULL(
                              (
                                  SELECT COUNT(mso2.MasterSupplierOrderID)
                                  FROM dbo.MasterSupplierOrders mso2 WITH (NOLOCK)
                                  WHERE mso2.OrderStatusID = 2
                                        AND mso2.SupplierNumber = mso.SupplierNumber
                                  GROUP BY mso2.SupplierNumber
                                  HAVING COUNT(mso2.MasterSupplierOrderID) > 0
                              ), 0) AS [Pending],
                        ISNULL(
                              (
                                  SELECT COUNT(mso2.MasterSupplierOrderID)
                                  FROM dbo.MasterSupplierOrders mso2 WITH (NOLOCK)
                                  WHERE mso2.OrderStatusID = 3
                                        AND mso2.SupplierNumber = mso.SupplierNumber
                                  GROUP BY mso2.SupplierNumber
                                  HAVING COUNT(mso2.MasterSupplierOrderID) > 0
                              ), 0) AS [Closed],
                        ISNULL(
                              (
                                  SELECT COUNT(mso2.MasterSupplierOrderID)
                                  FROM dbo.MasterSupplierOrders mso2 WITH (NOLOCK)
                                  WHERE mso2.OrderStatusID = 4
                                        AND mso2.SupplierNumber = mso.SupplierNumber
                                  GROUP BY mso2.SupplierNumber
                                  HAVING COUNT(mso2.MasterSupplierOrderID) > 0
                              ), 0) AS [Rejected]
                 FROM dbo.LinkMasterSupplierUser lmsu WITH (NOLOCK)
                      INNER JOIN dbo.MasterSupplierIdentification msi WITH (NOLOCK) ON lmsu.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                      INNER JOIN dbo.MasterSupplierOrders mso WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = mso.MasterSupplierIdentificationID
                      INNER JOIN MDOrderStatus mdos WITH (NOLOCK) ON mso.OrderStatusID = mdos.OrderStatusID
                 WHERE msi.IsActive = 1
					   AND lmsu.IsActive = 1
                       AND lmsu.UserID = @UserID;
             END;
     END;

GO
