USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierFlag]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[GetMasterSupplierFlag]
    @MasterSubsetID INT
   ,@SubsetTypeID INT
   ,@SupplierFlagTypeID INT
   ,@Value BIT = 0
AS
    BEGIN
        SET NOCOUNT ON;

	
		SELECT
			f.[MasterSupplierFlagID]
			,f.[SupplierFlagTypeID]
			,f.[Value]
			,CAST (IIF(fd.MasterSupplierFlagDetailID IS NOT NULL AND fd.Value IS NOT NULL, 1,0) AS BIT) AS IsDeceased
			,CAST(ISNULL(fd.Value, '0001-01-01') AS Date) AS DOD
			,f.[IsActive]
			,f.[EditDate]
			,f.[EditUser]
			,f.[CreatedDate]
			,f.[CreatedUserID]
			,f.[LastValidationDate]
			,ISNULL([RestrictionReason], '') [RestrictionReason]
			,ISNULL([RemoveReason], '') [RemoveReason]
		FROM
			[dbo].[MasterSupplierFlag] f WITH (NOLOCK)
			LEFT JOIN [dbo].[MasterSupplierFlagDetail] fd WITH (NOLOCK) ON f.MasterSupplierFlagID = fd.MasterSupplierFlagID
		WHERE
			[MasterSubsetID] = @MasterSubsetID
			AND [SubsetID] = @SubsetTypeID
			AND [SupplierFlagTypeID] = @SupplierFlagTypeID			 
    END
GO
