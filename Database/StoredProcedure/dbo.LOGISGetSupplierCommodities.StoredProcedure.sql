USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierCommodities]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns supplier commodity information for use on the LOGIS system
	AUTHOR:		JF van der Wateren

	DATE:		07/04/2016
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	07/04/2016	JF van der Wateren	1.0.0.0		Created
	25/04/2016	D. Dreyer			1.0.1.0		Updated commodity lookup to reflect correct location and family.
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierCommodities] 
@SupplierNumber VARCHAR(11)
AS
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT		DISTINCT 				
				ISNULL([MasterCommodity].Name,'') [Name],
				ISNULL([MasterCommodity].Description,'') [Description],
				CASE
					WHEN [MasterCommodity].[NationWide] = 1 THEN 'Nation Wide'
					WHEN [MasterCommodity].[ProvinceWide] = 1 THEN ISNULL([MDProvince].[Name],'')
					WHEN [MasterCommodityLocation].[MasterCommodityID] IS NULL THEN ''
					ELSE ISNULL([MDSuburb].[Name],'') + ', ' + ISNULL([MDCity].[Name],'')
				END [Location],
				ISNULL([MDCommodityFamily].Name,'') [Family],
				ISNULL(CASE [MasterCommodity].IsActive WHEN 1 THEN 'Active' WHEN 0 THEN 'Inactive' END,'') [Status]
	FROM		[MasterSupplierIdentification] 
	INNER JOIN	[LinkMasterSupplierCommodity] ON [LinkMasterSupplierCommodity].MasterSupplierIdentificationID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MasterCommodity] ON [MasterCommodity].MasterCommodityID = [LinkMasterSupplierCommodity].MasterCommodityID
	INNER JOIN	[MasterCommodityGroup] ON [MasterCommodityGroup].MasterCommodityID = [MasterCommodity].MasterCommodityID
	INNER JOIN	[MasterCommodityGroupItem] ON [MasterCommodityGroup].MasterCommodityGroupID = dbo.MasterCommodityGroupItem.MasterCommodityGroupID
	INNER JOIN	MDCommodity ON dbo.MasterCommodityGroupItem.CommodityID = MDCommodity.CommodityID
	INNER JOIN	MDCommodityClass ON MDCommodity.ClassID = dbo.MDCommodityClass.CommodityClassID 
	INNER JOIN	MDCommodityFamily ON dbo.MDCommodityClass.FamilyID = dbo.MDCommodityFamily.CommodityFamilyID 
	LEFT JOIN	[MasterCommodityLocation] ON [MasterCommodityLocation].MasterCommodityID = [MasterCommodity].MasterCommodityID
	LEFT JOIN	[MDWard] ON [MDWard].[WardID] = [MasterCommodityLocation].[WardID]
	LEFT JOIN	[MDSuburb] ON [MDWard].[SuburbID] = [MDSuburb].[SuburbID]
	LEFT JOIN	[MDCity] ON [MDCity].[CityID] = [MDSuburb].[CityID]
	LEFT JOIN	[MasterCommodityProvince] ON [MasterCommodity].MasterCommodityID = [MasterCommodityProvince].[MasterCommodityID]
	LEFT JOIN	[MDProvince]  ON [MDProvince].[ProvinceID] = [MasterCommodityProvince].ProvinceID
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber
GO
