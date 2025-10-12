USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkSystemNotificationsSystemNews]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkSystemNotificationsSystemNews
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkSystemNotificationsSystemNews]
(
    @SystemNewsID int,
    @SystemNotificationsID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF NOT EXISTS(SELECT 1 FROM [LinkSystemNotificationsSystemNews] WHERE SystemNotificationsID = @SystemNotificationsID AND SystemNewsID = @SystemNewsID)
	BEGIN

		INSERT INTO [dbo].[LinkSystemNotificationsSystemNews]
		(
			SystemNotificationsID,
			SystemNewsID
		)
		VALUES
		(
			@SystemNotificationsID,
			@SystemNewsID
		)

	END
END
GO
