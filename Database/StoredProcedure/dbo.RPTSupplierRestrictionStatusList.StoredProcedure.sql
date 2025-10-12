USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierRestrictionStatusList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Get Supplier Restriction Status List
-- =============================================
CREATE PROCEDURE [dbo].[RPTSupplierRestrictionStatusList]
AS
BEGIN
    SELECT DISTINCT Name, MDSupplierRestrictionStatusID AS Value
    FROM     [dbo].[MDSupplierRestrictionStatus]
    UNION
    SELECT 'status' AS Label, NULL AS Expr1
    FROM     [dbo].[MDSupplierRestrictionStatus] AS MDRFQStatus_1
    ORDER BY Value
END
GO
