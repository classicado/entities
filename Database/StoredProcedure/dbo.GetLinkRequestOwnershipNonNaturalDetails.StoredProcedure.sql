USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestOwnershipNonNaturalDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[GetLinkRequestOwnershipNonNaturalDetails] 
	  @RequestDetailID int, @RequestOwnershipNonNaturalID int
AS
BEGIN
	SET NOCOUNT ON;

	SELECT [RequestDetailID], [RequestOwnershipNonNaturalID]
	FROM [dbo].[LinkRequestOwnershipNonNatural] WITH (NOLOCK)
	WHERE [RequestDetailID] = @RequestDetailID AND 
		  [RequestOwnershipNonNaturalID] = @RequestOwnershipNonNaturalID;
END;


GO
