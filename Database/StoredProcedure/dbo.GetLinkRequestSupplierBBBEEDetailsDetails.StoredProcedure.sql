USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierBBBEEDetailsDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierBBBEEDetailsDetails]
(
	@RequestSupplierIdentificationID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    SELECT
		RequestSupplierIdentificationID,
		RequestBBBEEDetailsID
	FROM
		LinkRequestSupplierBBBEEDetails LRSDB WITH(NOLOCK)
	WHERE
		LRSDB.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
END

GO
