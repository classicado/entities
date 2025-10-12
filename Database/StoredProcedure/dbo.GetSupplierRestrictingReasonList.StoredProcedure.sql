USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictingReasonList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Abram Mmako
-- Create date:
-- Description:	Selects a list of all Supplier Restricting Reason List
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierRestrictingReasonList]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MDSupplierRestrictionRejectionReasonID]
        ,[Reason]
    FROM
        [dbo].[MDSupplierRestrictionRejectionReason] WITH (NOLOCK)
END

select * from MDSupplierRestrictionRejectionReason
GO
