USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierOwnershipNonNatural]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierOwnershipNonNatural](
	  @RequestOwnershipNonNaturalID int, @RequestSupplierIdentificationID int)
AS
BEGIN
	SET NOCOUNT ON;

	IF NOT EXISTS
	(
		SELECT 1
		FROM [LinkRequestSupplierOwnershipNonNatural] WITH (NOLOCK)
		WHERE RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND 
			  RequestOwnershipNonNaturalID = @RequestOwnershipNonNaturalID
	)
	BEGIN

		INSERT INTO [dbo].[LinkRequestSupplierOwnershipNonNatural]( [RequestOwnershipNonNaturalID], [RequestSupplierIdentificationID] )
		VALUES( @RequestOwnershipNonNaturalID, @RequestSupplierIdentificationID );

	END;
END;


GO
