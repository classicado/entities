USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDRestrictedSuppliers]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MDRestrictedSuppliers
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDRestrictedSuppliers]
(
    @RestrictedSupplierID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MDRestrictedSuppliers
    WHERE
        RestrictedSupplierID = @RestrictedSupplierID
        

END

GO
