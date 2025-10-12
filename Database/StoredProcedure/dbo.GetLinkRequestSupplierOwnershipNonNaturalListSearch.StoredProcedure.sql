USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierOwnershipNonNaturalListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[GetLinkRequestSupplierOwnershipNonNaturalListSearch](
	  @SearchValue varchar(500))
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '');

	SELECT RequestOwnershipNonNaturalID, RequestSupplierIdentificationID
	FROM LinkRequestSupplierOwnershipNonNatural WITH (NOLOCK);
END;


GO
