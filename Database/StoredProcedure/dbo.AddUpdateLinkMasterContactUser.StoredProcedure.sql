USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterContactUser]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterContactUser
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterContactUser]
    @MasterContactID int,
    @UserID int,
    @MasterContactIDOut int Output,
    @UserIDOut int Output
    
AS
BEGIN
	SET NOCOUNT ON;

	BEGIN

	if not exists(SELECT 1 from LinkMasterContactUser where MasterContactID = @MasterContactID AND UserID = @UserID)
	BEGIN
		INSERT INTO [dbo].[LinkMasterContactUser]
		(
			MasterContactID,
			UserID
		)
		VALUES
		(
			@MasterContactID,
			@UserID
		)
	END

		SET @MasterContactIDOut = @MasterContactID
		SET @UserIDOut = @UserID

	END
END
GO
