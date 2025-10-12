USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierOwnershipNonNatural]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierOwnershipNonNatural](
	  @MasterOwnershipNonNaturalID int, @MasterSupplierIdentificationID int)
AS
BEGIN
	SET NOCOUNT ON;
	BEGIN
		IF NOT EXISTS
		(
			SELECT 1
			FROM [dbo].[LinkMasterSupplierOwnershipNonNatural] WITH (NOLOCK)
			WHERE MasterOwnershipNonNaturalID = @MasterOwnershipNonNaturalID AND 
				  MasterSupplierIdentificationID = @MasterSupplierIdentificationID
		)
		BEGIN
			INSERT INTO [dbo].[LinkMasterSupplierOwnershipNonNatural]( MasterOwnershipNonNaturalID, MasterSupplierIdentificationID )
			VALUES( @MasterOwnershipNonNaturalID, @MasterSupplierIdentificationID );
		END;
	END;
END;

GO
