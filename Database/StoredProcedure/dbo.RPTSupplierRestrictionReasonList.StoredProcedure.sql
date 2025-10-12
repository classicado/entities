USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierRestrictionReasonList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Get SupplierRestrictionReasonList
-- =============================================
CREATE PROCEDURE [dbo].[RPTSupplierRestrictionReasonList]
AS
BEGIN
    SELECT DISTINCT Name, MDSupplierRestrictionRejectionReasonID AS Value
    FROM     [dbo].[MDSupplierRestrictionRejectionReason]
    UNION
    SELECT 'restriction reason' AS Label, NULL AS Expr1
    FROM     [dbo].[MDSupplierRestrictionRejectionReason] AS MDRFQStatus_1
    ORDER BY Value
END
GO
