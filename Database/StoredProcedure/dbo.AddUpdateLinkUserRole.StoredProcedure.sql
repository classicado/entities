USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkUserRole]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkUserRole

-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-05-30
-- Description:	Inserts or updates a LinkUserRole

-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkUserRole]
(
@LinkUserRoleID int,
@UserID int,
@RoleID int,
@LinkUserRoleIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @EventCode varchar(100);

	--Check to insert
	IF(@LinkUserRoleID = 0)
	BEGIN
		IF NOT EXISTS(SELECT 1 FROM [dbo].[LinkUserRole] WHERE [UserID] = @UserID AND [RoleID] = @RoleID)
		BEGIN

			SELECT @EventCode =  EventCode FROM [dbo].[UserRole]  WITH(NOLOCK) WHERE RoleID = @RoleID

			IF @EventCode LIKE 'ROLE_OOS_SUPPLIER_USER'
			BEGIN
				IF NOT EXISTS(SELECT 1 FROM [dbo].[LinkUserRole] LUR WITH(NOLOCK) 
				JOIN [dbo].[UserRole]  UR WITH(NOLOCK) ON UR.RoleID = LUR.RoleID
				WHERE UserID = @UserID 
				AND (UR.EventCode LIKE 'ROLE_OOS_SUPPLIER_USER' 
				OR UR.EventCode LIKE 'ROLE_ORGANSOS_SECONDARY'
				OR UR.EventCode LIKE 'ROLE_ORGANSOS_SYSTEM'
				OR UR.EventCode LIKE 'ROLE_ORGANSOS_MAIN'  
				OR UR.[EventCode] LIKE 'ROLE_OOS_GOVEMP_UPLOAD' 
				OR UR.[EventCode] LIKE 'ROLE_OOS_GOVEMP_UPLOAD_ESCALATION' 
				OR UR.[EventCode] LIKE 'ROLE_OOS_RFQ_DISTRIBUTOR'
				))
					BEGIN
						INSERT INTO [dbo].[LinkUserRole]
						(
							[UserID],
							[RoleID]    
						)
						VALUES
						(
							@UserID,
							@RoleID    
						)
					END
			END
			ELSE
			BEGIN 
				INSERT INTO [dbo].[LinkUserRole]
				(
					[UserID],
					[RoleID]    
				)
				VALUES
				(
					@UserID,
					@RoleID    
				)
			END

			SET @LinkUserRoleIDOut = SCOPE_IDENTITY()
		END
	END
	ELSE
	BEGIN
		UPDATE [dbo].[LinkUserRole]
		SET
			[UserID] = @UserID,
			[RoleID] = @RoleID    
		WHERE
			LinkUserRoleID = @LinkUserRoleID

		SET @LinkUserRoleIDOut = @LinkUserRoleID
	END
END

GO
