USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionCommentHistory]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Get Supplier Restriction Comment History
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierRestrictionCommentHistory] 
(
	@SupplierRestrictionID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		sc.Comment,
		sc.CreatedDate,
		cd.Name,
		cd.Surname
	FROM 
		SupplierRestrictionComment sc
		INNER JOIN ContactDetails cd on sc.CreatedUserId = cd.UserID
	WHERE sc.SupplierRestrictionID = @SupplierRestrictionID
	AND sc.Comment IS NOT NULL

END
GO
