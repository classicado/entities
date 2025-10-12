USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestOwnershipNonNatural]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[AddUpdateLinkRequestOwnershipNonNatural](
	  @RequestDetailID int, @RequestOwnershipNonNaturalID int)
AS
BEGIN
	SET NOCOUNT ON;

	IF NOT EXISTS
	(
		SELECT 1
		FROM [LinkRequestOwnershipNonNatural] WITH (NOLOCK)
		WHERE RequestDetailID = @RequestDetailID AND 
			  RequestOwnershipNonNaturalID = @RequestOwnershipNonNaturalID
	)
	BEGIN

		INSERT INTO [dbo].[LinkRequestOwnershipNonNatural]( [RequestDetailID], [RequestOwnershipNonNaturalID] )
		VALUES( @RequestDetailID, @RequestOwnershipNonNaturalID );

	END;
END;


GO
