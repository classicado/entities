USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierOwnershipDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSupplierOwnership
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierOwnershipDetails]
(
	@RequestOwnershipID Int,
	@RequestSupplierIdentificationID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestOwnershipID,
        RequestSupplierIdentificationID
        
	FROM
        LinkRequestSupplierOwnership WITH(NOLOCK)
	WHERE
		RequestOwnershipID = @RequestOwnershipID
		AND RequestSupplierIdentificationID = @RequestSupplierIdentificationID
END

GO
