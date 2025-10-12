USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionRemovalReasonList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 	2022-08-02
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierRestrictionRemovalReasonList]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MDSupplierRestrictionRemovalReasonID]
        ,[Name]
    FROM
        [dbo].[MDSupplierRestrictionRemovalReason] WITH (NOLOCK)
END
GO
