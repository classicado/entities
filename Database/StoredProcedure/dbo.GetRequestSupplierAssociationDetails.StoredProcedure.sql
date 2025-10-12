USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierAssociationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestSupplierAssociation
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSupplierAssociationDetails]
(
	@RequestSupplierIdentificationIDParent Int,
	@RequestSupplierIdentificationIDChild Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestSupplierIdentificationIDRequestor,
        RequestSupplierIdentificationIDRequested,
        AssociationTypeID
        
	FROM
        RequestSupplierAssociation WITH(NOLOCK)
	WHERE
		RequestSupplierIdentificationIDRequestor = @RequestSupplierIdentificationIDParent
		AND RequestSupplierIdentificationIDRequested = @RequestSupplierIdentificationIDChild
END

GO
