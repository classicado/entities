USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MOBGeneral]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Jacob Teunissen
-- 24 May 2016
-- This is a temporary procedure that should be removed at some point when developing the mobile app
-- =============================================
CREATE PROCEDURE [dbo].[MOBGeneral]
(
	@MOBInput varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT
		FULLTEXTCATALOGPROPERTY(cat.name,'ItemCount') AS [ItemCount],
		FULLTEXTCATALOGPROPERTY(cat.name,'IndexSize') AS [IndexSize],
		FULLTEXTCATALOGPROPERTY(cat.name,'MergeStatus') AS [MergeStatus],
		FULLTEXTCATALOGPROPERTY(cat.name,'PopulateCompletionAge') AS [PopulateCompletionAge],
		FULLTEXTCATALOGPROPERTY(cat.name,'PopulateStatus') AS [PopulateStatus],
		FULLTEXTCATALOGPROPERTY(cat.name,'ImportStatus') AS [ImportStatus]
	FROM sys.fulltext_catalogs AS cat
	FOR XML PATH('MOBGeneral'),  ELEMENTS XSINIL, TYPE

END


GO
