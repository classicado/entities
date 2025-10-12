USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RTPGetMyOrdersGroupedByStatus]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2016-12-01
-- Description:	Gets user supplier orders grouped by status
-- =============================================
CREATE PROCEDURE [dbo].[RTPGetMyOrdersGroupedByStatus](@Token VARCHAR(36))
AS
     BEGIN
         DECLARE @UserID INT= dbo.fn_ValidateSession(@Token);
         IF @UserID > 0
             BEGIN
                 SET NOCOUNT ON;
                 SELECT mdos.Name AS [OrderStatus],
                        COUNT(mso.MasterSupplierOrderID) AS [Orders]
                 FROM dbo.LinkMasterSupplierUser lmsu WITH (NOLOCK)
                      INNER JOIN dbo.MasterSupplierIdentification msi WITH (NOLOCK) ON lmsu.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                      INNER JOIN dbo.MasterSupplierOrders mso WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = mso.MasterSupplierIdentificationID
                      INNER JOIN MDOrderStatus mdos WITH (NOLOCK) ON mso.OrderStatusID = mdos.OrderStatusID
                 WHERE msi.IsActive = 1
					   AND lmsu.IsActive = 1
                       AND lmsu.UserID = @UserID
                 GROUP BY lmsu.UserID,
                          mdos.Name
                 HAVING COUNT(mso.MasterSupplierOrderID) > 0;
             END;
     END;

GO
