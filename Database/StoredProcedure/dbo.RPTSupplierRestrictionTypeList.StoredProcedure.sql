USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierRestrictionTypeList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Get Supplier Restriction Type List
-- =============================================
CREATE PROCEDURE [dbo].[RPTSupplierRestrictionTypeList]
AS
BEGIN
    SELECT DISTINCT Name, MDSupplierRestrictionTypeID AS Value
    FROM     [dbo].[MDSupplierRestrictionType]
    UNION
    SELECT 'restriction type' AS Label, NULL AS Expr1
    FROM     [dbo].[MDSupplierRestrictionType] AS MDRFQStatus_1
    ORDER BY Value
END
GO
