USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierFlagDetailsBySubset]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects the details for the specified RequestSupplierFlag
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSupplierFlagDetailsBySubset]
    @RequestSubsetID INT
   ,@MasterSubsetID INT
   ,@SubsetTypeID INT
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
		,ISNULL([SubmitDate], '1900/01/01') [SubmitDate]
	FROM
        [RequestSupplierFlag] WITH(NOLOCK)
	WHERE
		[RequestSubsetID] = @RequestSubsetID 
		AND [MasterSubsetID] = @MasterSubsetID 
		AND [SubsetID] = @SubsetTypeID;      
END
GO
