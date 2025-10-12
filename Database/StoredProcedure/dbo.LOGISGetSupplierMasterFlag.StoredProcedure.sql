USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierMasterFlag]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns the flags for a supplier master record for use on the LOGIS system
	AUTHOR:		JF van der Wateren

	DATE:		12/04/2016
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	12/04/2016	JF van der Wateren	1.0.0.0		Created
	25/04/2016	D. Dreyer			1.0.1.0		Updated joins based on feedback regarding usage of flags
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierMasterFlag]
@SupplierNumber VARCHAR(11) 
AS
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT 		DISTINCT
				ISNULL([MDSupplierFlag].Description,'') [SupplierFlag]
	FROM		[MasterSupplierIdentification] WITH (NOLOCK)
	INNER JOIN	[MasterSupplierFlag] WITH(NOLOCK) ON [MasterSupplierFlag].MasterSubsetID  = [MasterSupplierIdentification].[MasterSupplierIdentificationID]
	AND			[MasterSupplierFlag].[Value] = 1
	INNER JOIN	[MDSupplierFlag] WITH(NOLOCK) ON [MDSupplierFlag].SupplierFlagID = [MasterSupplierFlag].SupplierFlagTypeID 
	INNER JOIN	[MDSubset] WITH(NOLOCK) ON [MDSubset].SubsetID = [MasterSupplierFlag].SubsetID 
	AND			[MDSubset].Name = 'Supplier Identification'	
	WHERE [MasterSupplierIdentification].SupplierNumber = @SupplierNumber
GO
