USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierIdentification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-29
-- Description:	Inserts or updates a LinkMasterSupplierIdentification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierIdentification]
	 @MasterSupplierIdentificationID INT
	,@MasterSupplierDetailID INT
AS
BEGIN
	SET NOCOUNT ON;

	IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkMasterSupplierIdentification] WITH(NOLOCK) WHERE [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID AND [MasterSupplierDetailID] = @MasterSupplierDetailID)
		INSERT INTO [dbo].[LinkMasterSupplierIdentification]
			([MasterSupplierIdentificationID]
			,[MasterSupplierDetailID])
		VALUES
			(@MasterSupplierIdentificationID
			,@MasterSupplierDetailID);
END

GO
