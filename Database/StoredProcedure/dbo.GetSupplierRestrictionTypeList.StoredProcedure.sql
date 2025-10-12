USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionTypeList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Abram Mmako
-- Create date:
-- Description:	Selects a list of all Supplier Restriction Type List
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierRestrictionTypeList]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MDSupplierRestrictionTypeID]
        ,[Name]
    FROM
        [dbo].[MDSupplierRestrictionType] WITH (NOLOCK)
END
GO
