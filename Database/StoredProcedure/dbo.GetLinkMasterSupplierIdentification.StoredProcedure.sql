USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierIdentification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-29
-- Description:	Selects the details for the specified LinkMasterSupplierIdentification
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierIdentification]
	 @MasterSupplierIdentificationID INT = 0
	,@MasterSupplierDetailID INT = 0
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	    [MasterSupplierIdentificationID]
	   ,[MasterSupplierDetailID] 
	FROM [dbo].[LinkMasterSupplierIdentification] WITH(NOLOCK)
	WHERE
		((@MasterSupplierIdentificationID <> 0 AND [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID) OR
		(@MasterSupplierIdentificationID = 0 AND [MasterSupplierDetailID] = @MasterSupplierDetailID));
END

GO
