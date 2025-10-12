USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RTPGetMyOrdersGroupedByOoS]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2016-12-01
-- Description:	Gets user supplier orders grouped by organ of state
-- =============================================
CREATE PROCEDURE [dbo].[RTPGetMyOrdersGroupedByOoS](@Token VARCHAR(36))
AS
     BEGIN
         DECLARE @UserID INT= dbo.fn_ValidateSession(@Token);
         IF @UserID > 0
             BEGIN
                 SET NOCOUNT ON;
                 SELECT TOP 5 mdgov.Name AS [OrganOfState], COUNT(mso.MasterSupplierOrderID) AS [Orders]
                 FROM dbo.LinkMasterSupplierUser lmsu WITH (NOLOCK)
                      INNER JOIN dbo.MasterSupplierIdentification msi WITH (NOLOCK) ON lmsu.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                      INNER JOIN dbo.MasterSupplierOrders mso WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = mso.MasterSupplierIdentificationID
                      INNER JOIN MDGovernmentType mdgov WITH (NOLOCK) ON mso.GovernmentTypeID = mdgov.GovernmentTypeID
                 WHERE msi.IsActive = 1
					   AND lmsu.IsActive = 1
                       AND lmsu.UserID = @UserID
                 GROUP BY lmsu.UserID,
                          mdgov.Name
                 HAVING COUNT(mso.MasterSupplierOrderID) > 0
                 ORDER BY [Orders] DESC, [OrganOfState];
             END;
     END;

GO
