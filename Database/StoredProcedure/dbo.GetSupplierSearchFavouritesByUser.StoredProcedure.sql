USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierSearchFavouritesByUser]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierSearchFavouritesByUser]
(
	@UserID Int,
	@MyFavourites Bit,
	@PublishedInternal Bit,
	@PublishedExternal Bit,
	@SearchQuery Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SET @SearchQuery = ISNULL(@SearchQuery, '%')

	DECLARE @UserGovTypeID Int
	SET @UserGovTypeID = (SELECT top 1
							OrganOfStateID FROM LinkOrganOfStateUser WHERE UserID = @UserID)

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
		(
			@MyFavourites = 1 OR @PublishedInternal = 1 OR @PublishedExternal = 1 
		)
		AND 
		(
			(
				@MyFavourites = 1 
				AND F.UserID = @UserID
			)
			OR
			@MyFavourites = 0
		)
		AND
		(
			(
				@PublishedInternal = 1 
				AND F.IsPublishInternal = 1 
				AND F.GovernmentTypeID = @UserGovTypeID
				AND (Getdate() BETWEEN F.InternalStartDate AND F.InternalEndDate)
			)
			OR
			@PublishedInternal = 0
		)
		AND
		(
			(
				@PublishedExternal = 1 
				AND F.IsPublishExternal = 1 
				AND F.GovernmentTypeID = @UserGovTypeID 
				AND (Getdate() BETWEEN F.ExternalStartDate AND F.ExternalEndDate)
			)
			OR
			@PublishedExternal = 0
		)
		AND
		(
			F.[Name] LIKE '%' + @SearchQuery + '%'
			OR 
			F.[Description] LIKE '%' + @SearchQuery + '%'
			OR 
			F.TenderRefNumber LIKE '%' + @SearchQuery + '%'
			OR 
			CDE.Email LIKE '%' + @SearchQuery + '%'
			OR 
			CDC.Email LIKE '%' + @SearchQuery + '%'
			OR
			CAST(F.SupplierSearchFavouriteID as varchar(50)) = @SearchQuery
		)
END

GO
