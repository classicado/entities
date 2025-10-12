USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestSupplierAssociation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestSupplierAssociation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestSupplierAssociation]
(
@RequestSupplierIdentificationIDParent int,
@RequestSupplierIdentificationIDChild int,
@AssociationTypeID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS (SELECT 1 FROM [RequestSupplierAssociation] WITH(NOLOCK) WHERE RequestSupplierIdentificationIDRequestor = @RequestSupplierIdentificationIDParent AND RequestSupplierIdentificationIDRequested = @RequestSupplierIdentificationIDChild)
BEGIN

INSERT INTO [dbo].[RequestSupplierAssociation]
(
    [RequestSupplierIdentificationIDRequestor],
    [RequestSupplierIdentificationIDRequested],
    [AssociationTypeID]
    
)
VALUES
(
    @RequestSupplierIdentificationIDParent,
    @RequestSupplierIdentificationIDChild,
    @AssociationTypeID
    
)

END
END

GO
