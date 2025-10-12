USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RTPGetMyOrdersCount]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2016-12-01
-- Description:	Gets user supplier orders count
-- =============================================
CREATE PROCEDURE [dbo].[RTPGetMyOrdersCount](@Token VARCHAR(36))
AS
     BEGIN
         DECLARE @UserID INT= dbo.fn_ValidateSession(@Token);
         IF @UserID > 0
             BEGIN
                 SET NOCOUNT ON;
                 --SELECT COUNT(mso.MasterSupplierOrderID) AS [Orders]
                 --FROM dbo.LinkMasterSupplierUser lmsu WITH (NOLOCK)
                 --     INNER JOIN dbo.MasterSupplierIdentification msi WITH (NOLOCK) ON lmsu.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
                 --     INNER JOIN dbo.MasterSupplierOrders mso WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = mso.MasterSupplierIdentificationID
                 --WHERE msi.IsActive = 1
                 --      AND lmsu.UserID = @UserID
                 --HAVING COUNT(mso.MasterSupplierOrderID) > 0;
					CREATE TABLE #tmp_count
					(
						Orders INT
					)

					INSERT INTO #tmp_count ([Orders])
					SELECT TOP 5 COUNT(mso.MasterSupplierOrderID) AS [Orders]
					FROM dbo.LinkMasterSupplierUser lmsu WITH (NOLOCK)
						INNER JOIN dbo.MasterSupplierIdentification msi WITH (NOLOCK) ON lmsu.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
						INNER JOIN dbo.MasterSupplierOrders mso WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = mso.MasterSupplierIdentificationID
						INNER JOIN MDGovernmentType mdgov WITH (NOLOCK) ON mso.GovernmentTypeID = mdgov.GovernmentTypeID
					WHERE msi.IsActive = 1
						AND lmsu.UserID = @UserID
						AND lmsu.IsActive = 1
					GROUP BY lmsu.UserID,
							mdgov.Name
					HAVING COUNT(mso.MasterSupplierOrderID) > 0
					ORDER BY [Orders] DESC

					SELECT SUM(t.Orders) AS [Orders] FROM #tmp_count t

					DROP TABLE #tmp_count
             END;
	    ELSE
		   BEGIN 
			 SELECT 0
		   END;
     END;

GO
