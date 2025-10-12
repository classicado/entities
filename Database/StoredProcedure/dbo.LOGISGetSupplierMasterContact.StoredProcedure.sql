USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierMasterContact]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns supplier master contact information for use on the LOGIS system
	AUTHOR:		JF van der Wateren

	DATE:		15/02/2016
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	15/02/2016	JF van der Wateren	1.0.0.0		Created
	06/04/2016	JF van der Wateren	2.0.0.0		Added additional fields
	2017/06/09	D. Dreyer			2.0.1.0		Updated proc due to changes on contact type from single to multiple
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierMasterContact] 
@SupplierNumber VARCHAR(11)
AS
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT	DISTINCT 
			ISNULL([MDContactType].Name,'') [ContactType],
			[MasterContact].MasterContactID,
			ISNULL([MasterContact].EmailAddress,'') [EmailAddress],
			ISNULL([MasterContact].TelephoneNumber,'') [TelephoneNumber],
			ISNULL([MasterContact].CellphoneNumber,'') [CellphoneNumber],
			ISNULL([MasterContact].TollFreeNumber,'') [TollFreeNumber],
			ISNULL([MasterContact].FaxNumber,'') [FaxNumber],
			[MasterContact].IsPreferred,
			ISNULL([MasterContact].Name,'') [Name],
			ISNULL([MasterContact].Surname,'') [Surname],
			ISNULL(CASE [MasterContact].IsActive WHEN 1 THEN 'Active' WHEN 0 THEN 'Inactive' END,'') [Status]				
	FROM		
			[MasterSupplierIdentification]
	INNER JOIN	
			[LinkMasterSupplierContact]
		ON	[LinkMasterSupplierContact].[MasterSupplierID] = [MasterSupplierIdentificatiON].[MasterSupplierIdentificatiONID]
	INNER JOIN	
			[MasterContact]
		ON	[MasterContact].[MasterContactID] = [LinkMasterSupplierContact].[MasterContactID]
	INNER JOIN	
			[LinkMasterContactType]
		ON	[LinkMasterContactType].[MasterContactID] = [MasterContact].[MasterContactID]
	INNER JOIN	
			[MDContactType]
		ON	[MDContactType].[ContactTypeID] = (	SELECT TOP 1 [ContactTypeID]
												FROM [LinkMasterContactType]
												WHERE [MasterContactID] = [MasterContact].[MasterContactID]
												ORDER BY [ContactTypeID] DESC)
	WHERE 
			[MasterSupplierIdentification].[SupplierNumber] = @SupplierNumber
GO
