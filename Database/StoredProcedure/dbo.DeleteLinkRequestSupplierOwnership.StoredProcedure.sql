USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkRequestSupplierOwnership]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified LinkRequestSupplierOwnership
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkRequestSupplierOwnership]
(
    @RequestOwnershipID int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM LinkRequestSupplierOwnership
    WHERE
        RequestOwnershipID = @RequestOwnershipID

END
GO
