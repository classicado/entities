USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierOwnershipNonNaturalDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[GetLinkRequestSupplierOwnershipNonNaturalDetails](
	  @RequestOwnershipNonNaturalID int, @RequestSupplierIdentificationID int)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT RequestOwnershipNonNaturalID, RequestSupplierIdentificationID
	FROM LinkRequestSupplierOwnershipNonNatural WITH (NOLOCK)
	WHERE RequestOwnershipNonNaturalID = @RequestOwnershipNonNaturalID AND 
		  RequestSupplierIdentificationID = @RequestSupplierIdentificationID;
END;


GO
