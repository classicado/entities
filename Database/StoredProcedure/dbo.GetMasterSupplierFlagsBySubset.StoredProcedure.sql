USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierFlagsBySubset]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Gets a list of entity type MasterSupplierFlag
-- Usage:		EXEC [dbo].[GetMasterSupplierFlagsBySubset] 130283, 6
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierFlagsBySubset]
    @MasterSubsetID INT
   ,@SubsetTypeID INT
AS
BEGIN
    SET NOCOUNT ON;
	
    SELECT 
		 B.[MasterSupplierFlagID]
        ,B.[SupplierFlagTypeID]
        ,A.[Name] [SupplierFlagType]
        ,A.[Description] [SupplierFlagDescription]
        ,B.[Value]
        ,B.[MasterSubsetID]
        ,B.[SubsetID]
        ,B.[IsActive]
        ,B.[EditDate]
        ,B.[EditUser]
        ,B.[CreatedDate]
        ,B.[CreatedUserID]
        ,B.[LastValidationDate]
	FROM [dbo].[MDSupplierFlag] A WITH(NOLOCK)
	INNER JOIN [dbo].[MasterSupplierFlag] B WITH (NOLOCK) ON B.[SupplierFlagTypeID] = A.[SupplierFlagID]
																AND B.[MasterSubsetID] = @MasterSubsetID
																AND B.[SubsetID] = @SubsetTypeID
	ORDER BY 
		B.[SupplierFlagTypeID]
END
GO
