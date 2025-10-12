USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkSystemNewsRoles]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkSystemNewsRoles
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkSystemNewsRoles]
(
    @RoleID int,
    @SystemNewsID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF NOT EXISTS(SELECT 1 FROM [LinkSystemNewsRoles] WHERE RoleID = @RoleID AND SystemNewsID = @SystemNewsID)
	BEGIN

		INSERT INTO [dbo].[LinkSystemNewsRoles]
		(
			SystemNewsID,
			RoleID
		)
		VALUES
		(
			@SystemNewsID,
			@RoleID
		)

	END

END
GO
