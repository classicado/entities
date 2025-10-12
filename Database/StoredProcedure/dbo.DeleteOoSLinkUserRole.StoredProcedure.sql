USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteOoSLinkUserRole]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-05-30
-- Description:	Delete LinkUserRole for selected Organ of state
-- =============================================
CREATE PROCEDURE [dbo].[DeleteOoSLinkUserRole] 
	-- Add the parameters for the stored procedure here
	@UserID INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DELETE LUR
	FROM [dbo].[LinkUserRole] LUR WITH(NOLOCK)
	INNER JOIN [dbo].[UserRole] UR WITH(NOLOCK)
	ON ur.RoleID = LUR.RoleID
	WHERE LUR.UserID = @UserID
	AND (UR.EventCode = 'ROLE_SUPPORT' 
	OR UR.EventCode = 'ROLE_ORGANSOS_SECONDARY'
	OR UR.EventCode = 'ROLE_ORGANSOS_SYSTEM'
	OR UR.EventCode = 'ROLE_OOS_SUPPLIER_USER'
	OR UR.EventCode = 'ROLE_ORGANSOS_MAIN' 
	OR UR.[EventCode] = 'ROLE_OOS_GOVEMP_UPLOAD' 
	OR UR.[EventCode] = 'ROLE_OOS_GOVEMP_UPLOAD_ESCALATION' 
	OR UR.[EventCode] = 'ROLE_OOS_RFQ_DISTRIBUTOR' 
	OR UR.[EventCode] = 'OOS_REPORTING_USER' 
				)

	IF EXISTS(SELECT 1 FROM [dbo].[LinkOrganOfStateUser] LUR WITH(NOLOCK) 
		JOIN [dbo].[UserRole]  UR WITH(NOLOCK) ON UR.RoleID = LUR.RoleID
		WHERE UserID = @UserID 
		AND (UR.EventCode LIKE 'ROLE_SUPPORT' 
		OR UR.EventCode LIKE 'ROLE_ORGANSOS_SECONDARY'
		OR UR.EventCode LIKE 'ROLE_ORGANSOS_SYSTEM'
		OR UR.EventCode LIKE 'ROLE_OOS_SUPPLIER_USER'
		OR UR.EventCode LIKE 'ROLE_ORGANSOS_MAIN' 
		OR UR.[EventCode] LIKE 'ROLE_OOS_GOVEMP_UPLOAD' 
		OR UR.[EventCode] LIKE 'ROLE_OOS_GOVEMP_UPLOAD_ESCALATION' 
		OR UR.[EventCode] LIKE 'ROLE_OOS_RFQ_DISTRIBUTOR'	
		OR UR.[EventCode] LIKE 'OOS_REPORTING_USER' 	
		))
			BEGIN
				DELETE LUR
				FROM [dbo].[LinkOrganOfStateUser] LUR WITH(NOLOCK)
				INNER JOIN [dbo].[UserRole] UR WITH(NOLOCK)
				ON ur.RoleID = LUR.RoleID
				WHERE LUR.UserID = @UserID
				AND (UR.EventCode = 'ROLE_SUPPORT' 
				OR UR.EventCode = 'ROLE_ORGANSOS_SECONDARY'
				OR UR.EventCode = 'ROLE_ORGANSOS_SYSTEM'
				OR UR.EventCode = 'ROLE_OOS_SUPPLIER_USER'
				OR UR.EventCode = 'ROLE_ORGANSOS_MAIN' 
				OR UR.[EventCode] = 'ROLE_OOS_GOVEMP_UPLOAD' 
				OR UR.[EventCode] = 'ROLE_OOS_GOVEMP_UPLOAD_ESCALATION' 
				OR UR.[EventCode] = 'ROLE_OOS_RFQ_DISTRIBUTOR'	 
				OR UR.[EventCode] = 'OOS_REPORTING_USER'				
				)
			END
END
GO
