USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierContact]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterSupplierContact
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierContact]
    @MasterContactID int,
    @MasterSupplierID int,
    @MasterContactIDOut int Output,
    @MasterSupplierIDOut int Output
    
AS
BEGIN
	SET NOCOUNT ON;

	BEGIN

	IF NOT EXISTS (SELECT 1 FROM [LinkMasterSupplierContact] WITH(NOLOCK) WHERE [MasterContactID] = @MasterContactID AND [MasterSupplierID] = @MasterSupplierID )
        BEGIN
		INSERT INTO [dbo].[LinkMasterSupplierContact]
		(
			MasterContactID,
			MasterSupplierID
		)
		VALUES
		(
			@MasterContactID,
			@MasterSupplierID
		)
	END

	SET @MasterContactIDOut = @MasterContactID
	SET @MasterSupplierIDOut = @MasterSupplierID

	END

END

GO
