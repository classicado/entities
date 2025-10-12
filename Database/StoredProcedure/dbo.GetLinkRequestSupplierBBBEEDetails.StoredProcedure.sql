USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierBBBEEDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSupplierBBBEE
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierBBBEEDetails]
(
	@RequestBBBEEID Int,
	@RequestSupplierIdentificationID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestBBBEEID,
        RequestSupplierIdentificationID
        
	FROM
        LinkRequestSupplierBBBEE WITH(NOLOCK)
	WHERE
		RequestBBBEEID = @RequestBBBEEID
		AND RequestSupplierIdentificationID = @RequestSupplierIdentificationID
END

GO
