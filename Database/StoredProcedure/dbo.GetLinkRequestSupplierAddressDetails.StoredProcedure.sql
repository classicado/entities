USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierAddressDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSupplierAddress
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierAddressDetails]
(
	@RequestSupplierIdentificationID Int,
	@RequestAddressID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestSupplierIdentificationID,
        RequestAddressID
        
	FROM
        LinkRequestSupplierAddress WITH(NOLOCK)
	WHERE
		RequestSupplierIdentificationID = @RequestSupplierIdentificationID
		AND RequestAddressID = @RequestAddressID
END

GO
