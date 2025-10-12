USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSupplierSearchFavourite]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSupplierSearchFavourite]
(
	@SupplierSearchFavouriteID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    Delete from SupplierSearchFavouriteQueryParameters where SupplierSearchFavouriteID  = @SupplierSearchFavouriteID

	Delete from SupplierSearchFavourites where SupplierSearchFavouriteID  = @SupplierSearchFavouriteID
END

GO
