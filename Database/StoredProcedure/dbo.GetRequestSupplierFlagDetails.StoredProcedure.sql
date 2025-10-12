USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierFlagDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[GetRequestSupplierFlagDetails]
    @RequestSupplierFlagID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
         [RequestSupplierFlagID]
        ,[SupplierFlagTypeID]
        ,[Value]
        ,[RequestSubsetID]
        ,[MasterSubsetID]
        ,[SubsetID]
        ,[IsActive]
        ,[EditDate]
        ,[EditUser]
        ,[CreatedDate]
        ,[CreatedUserID]
        ,[MasterSupplierFlagID]
		,[LastValidationDate]
		,ISNULL([RestrictionReason], '') [RestrictionReason]
		,ISNULL([RemoveReason], '') [RemoveReason]
		,ISNULL([SubmitDate], '1900/01/01') [SubmitDate]
	FROM
        [RequestSupplierFlag] WITH(NOLOCK)
	WHERE
		RequestSupplierFlagID = @RequestSupplierFlagID
END
GO
