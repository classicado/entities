USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierSearchFavouritesSubcontractor]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierSearchFavouritesSubcontractor]
(
	@TenderRefNumber Varchar(50)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SET @TenderRefNumber = ISNULL(@TenderRefNumber, '')
	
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
		F.IsPublishExternal = 1
		AND (Getdate() BETWEEN F.ExternalStartDate AND F.ExternalEndDate)
		AND F.TenderRefNumber = @TenderRefNumber
END


GO
