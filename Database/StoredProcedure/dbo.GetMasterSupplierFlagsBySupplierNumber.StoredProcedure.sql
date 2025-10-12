USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierFlagsBySupplierNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Gets a list of entity type MasterSupplierFlag
-- Usage:		EXEC [dbo].[GetMasterSupplierFlagsBySupplierNumber] 'MAAA0113689'
-- =============================================
-- Change History --
-- Chnaged By:		Wickus Odendaal
-- Change date:		2016-05-17
-- Change made:		Re-write as the previouse statement made no sense.
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierFlagsBySupplierNumber]
    @MasterSupplierNumber VARCHAR (11)
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT 
		 C.[MasterSupplierFlagID]
		,C.[SupplierFlagTypeID]
		,D.[Name] [SupplierFlagType]
		,D.[Description] [SupplierFlagDescription]
		,C.[Value]
		,C.[MasterSubsetID]
		,C.[SubsetID]
		,C.[IsActive]
		,C.[EditDate]
		,C.[EditUser]
		,C.[CreatedDate]
		,C.[CreatedUserID]
		,C.[LastValidationDate]
	FROM [dbo].[MasterSupplierIdentification] A WITH(NOLOCK)
	INNER JOIN [dbo].[LinkMasterSupplierSupplierFlag] B WITH(NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MasterSupplierFlag] C WITH(NOLOCK) ON C.[MasterSupplierFlagID] = B.[MasterSupplierFlagID]
	INNER JOIN [dbo].[MDSubset] E WITH(NOLOCK) ON E.[SubsetID] = C.[SubsetID]
									AND E.[Name] = 'Supplier Identification'
	INNER JOIN [dbo].[MDSupplierFlag] D WITH(NOLOCK) ON D.[SupplierFlagID] = C.[SupplierFlagTypeID]
	WHERE 
		[SupplierNumber] = @MasterSupplierNumber;

--  SELECT
  --       MSF.[MasterSupplierFlagID]
  --      ,MSF.[SupplierFlagTypeID]
  --      ,MDSF.[Name] [SupplierFlagType]
  --      ,MDSF.[Description] [SupplierFlagDescription]
  --      ,MSF.[Value]
  --      ,MSF.[MasterSubsetID]
  --      ,MSF.[SubsetID]
  --      ,MSF.[IsActive]
  --      ,MSF.[EditDate]
  --      ,MSF.[EditUser]
  --      ,MSF.[CreatedDate]
  --      ,MSF.[CreatedUserID]
		--,MSF.[LastValidationDate]
  --  FROM
  --      [dbo].[MasterSupplierFlag] MSF WITH (NOLOCK)
  --  INNER JOIN [dbo].[MDSupplierFlag] MDSF WITH (NOLOCK) ON MDSF.[SupplierFlagID] = MSF.[SupplierFlagTypeID]
  --  LEFT JOIN [dbo].[LinkMasterSupplierSupplierFlag] LMSSF ON MSF.[MasterSupplierFlagID] = LMSSF.[MasterSupplierFlagID]
  --  LEFT JOIN [dbo].[MasterSupplierIdentification] MSI ON MSI.[MasterSupplierIdentificationID] = LMSSF.[MasterSupplierIdentificationID]
		--												  AND MSI.[SupplierNumber] = @MasterSupplierNumber
  --  WHERE
        
  --      AND MSF.[SubsetID] = (SELECT
  --                              [SubsetID]
  --                          FROM
  --                              [dbo].[MDSubset] WITH(NOLOCK)
  --                          WHERE
  --                              [Name] = 'Supplier Identification'
 --                            )
END
GO
