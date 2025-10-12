USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierFlagsBySubset]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Gets a list of entity type RequestSupplierFlag
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSupplierFlagsBySubset]
     @RequestSubsetID INT
    ,@MasterSubsetID INT
    ,@SubsetTypeID INT
AS
BEGIN
	SET NOCOUNT ON;
	
	SELECT
         RSF.[RequestSupplierFlagID]
        ,RSF.[SupplierFlagTypeID]
		,MDSF.[Name] [SupplierFlagType]
		,MDSF.[Description] [SupplierFlagDescription]
        ,RSF.[Value]
        ,RSF.[RequestSubsetID]
        ,RSF.[MasterSubsetID]
        ,RSF.[SubsetID]
        ,RSF.[IsActive]
        ,RSF.[EditDate]
        ,RSF.[EditUser]
        ,RSF.[CreatedDate]
        ,RSF.[CreatedUserID]
        ,RSF.[MasterSupplierFlagID]
		,RSF.[LastValidationDate]
    FROM
        [dbo].[RequestSupplierFlag] RSF WITH (NOLOCK)
		INNER JOIN [dbo].[MDSupplierFlag] MDSF WITH (NOLOCK) ON MDSF.[SupplierFlagID] = RSF.[SupplierFlagTypeID]
    WHERE
        [RequestSubsetID] = @RequestSubsetID
	    AND [SubsetID] = @SubsetTypeID;
END
GO
