USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierSearchFavouriteDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierSearchFavouriteDetails]
(
	@SupplierSearchFavouriteID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SELECT
		F.SupplierSearchFavouriteID
		,F.UserID
		,F.GovernmentTypeID
		,F.[Name]
		,F.[Description]
		,F.TenderRefNumber
		,F.IsPublishInternal
		,F.InternalStartDate
		,F.InternalEndDate
		,F.IsPublishExternal
		,F.ExternalStartDate
		,F.ExternalEndDate
		,F.CreatedUserID
		,F.CreatedDate
		,F.EditUserID
		,F.EditDate
		,CDE.Email AS EditUser
		,CDC.Email AS CreatedUser
		,GT.Name AS GovernmentTypeName
	FROM
		[dbo].[SupplierSearchFavourites] F
		LEFT JOIN [ContactDetails] CDE
		ON CDE.UserID = F.EditUserID
		LEFT JOIN [ContactDetails] CDC
		ON CDC.UserID = F.CreatedUserID
		LEFT JOIN MDGovernmentType GT
		ON GT.GovernmentTypeID = F.GovernmentTypeID
	WHERE
		SupplierSearchFavouriteID = @SupplierSearchFavouriteID
END

GO
