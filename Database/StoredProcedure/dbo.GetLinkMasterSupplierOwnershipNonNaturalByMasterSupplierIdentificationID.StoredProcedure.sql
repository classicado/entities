USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierOwnershipNonNaturalByMasterSupplierIdentificationID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[GetLinkMasterSupplierOwnershipNonNaturalByMasterSupplierIdentificationID] 
	  @MasterSupplierIdentificationID int
AS
BEGIN
	SET NOCOUNT ON;

	SELECT [MasterOwnershipNonNaturalID], [MasterSupplierIdentificationID]
	FROM [dbo].[LinkMasterSupplierOwnershipNonNatural] WITH (NOLOCK)
	WHERE [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
END;

GO
