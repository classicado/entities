USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierIdentificationListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-29
-- Description:		Selects a list of all GetLinkMasterSupplierIdentification for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierIdentificationListSearch]
	 @SearchValue VARCHAR(500)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	    [MasterSupplierIdentificationID]
	   ,[MasterSupplierDetailID] 
	FROM [dbo].[LinkMasterSupplierIdentification] WITH(NOLOCK)
	WHERE
        (([MasterSupplierIdentificationID] LIKE '%' + @SearchValue + '%') OR
		([MasterSupplierDetailID] LIKE '%' + @SearchValue + '%'))
    ORDER BY
        [MasterSupplierIdentificationID];
END

GO
