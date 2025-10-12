USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SupplierNumberSearch]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date:
-- Description:	Selects for legal name of all supplier, Required for Association quick search/ outfocus search.
-- =============================================
CREATE PROCEDURE [dbo].[SupplierNumberSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
		MSI.SupplierNumber,
        MSD.LegalName
	FROM
        MasterSupplierDetail MSD WITH(NOLOCK) INNER JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON
		MSD.MasterSupplierIdentificationID = MSI.MasterSupplierIdentificationID
	WHERE
		(
			MSI.SupplierNumber = @SearchValue 
		)
END

GO
