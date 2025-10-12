USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkRequestSupplierOwnershipNonNatural]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[DeleteLinkRequestSupplierOwnershipNonNatural](
	  @RequestOwnershipNonNaturalID int)
AS
BEGIN
	SET NOCOUNT ON;

	DELETE FROM LinkRequestSupplierOwnershipNonNatural
	WHERE RequestOwnershipNonNaturalID = @RequestOwnershipNonNaturalID;

END;

GO
