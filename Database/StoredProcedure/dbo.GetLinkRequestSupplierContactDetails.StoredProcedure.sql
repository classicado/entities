USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierContactDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSupplierContact
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierContactDetails]
(
	@RequestContactID Int,
	@RequestSupplierIdentificationID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestContactID,
        RequestSupplierIdentificationID
        
	FROM
        LinkRequestSupplierContact WITH(NOLOCK)
	WHERE
		RequestContactID = @RequestContactID
		AND RequestSupplierIdentificationID = @RequestSupplierIdentificationID
END

GO
