USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierOwnershipByMasterSupplierID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-06-02
-- Description:	Get Link Master Supplier Ownership By MasterSupplierID
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierOwnershipByMasterSupplierID]
	@MasterSupplierID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	    [MasterOwnershipID]
	   ,[MasterSupplierID] 
	FROM [dbo].[LinkMasterSupplierOwnership] WITH(NOLOCK)
	WHERE
		[MasterSupplierID] = @MasterSupplierID;
END
GO
