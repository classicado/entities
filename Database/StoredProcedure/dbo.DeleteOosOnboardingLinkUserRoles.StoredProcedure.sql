USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteOosOnboardingLinkUserRoles]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Ndamu Savhase
-- Create date: 06-09-2016
-- Description:	Delete the user and onboarding OoS roles
-- =============================================
CREATE PROCEDURE [dbo].[DeleteOosOnboardingLinkUserRoles]
(
    @UserID int     
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE lur
	FROM [dbo].[LinkUserRole] lur
	INNER JOIN [dbo].[UserRole] ur ON ur.RoleID = lur.RoleID
    WHERE
        lur.UserID = @UserID 
		

		--AND ur.EventCode IN (    --- Commented out the whole end clause because we want to delete every role assigned to this user
		--	'ROLE_ORGANSOS_MAIN',
		--	'ROLE_ORGANSOS_SECONDARY', 
		--	'ROLE_OOS_SUPPLIER_USER', 
		--	'ROLE_ORGANSOS_SYSTEM', 
		--	'ROLE_SUPPORT', 
		--	'ROLE_SUPPORT_TECHNICAL', 
		--	'ROLE_OOS_GOVEMP_UPLOAD', 
		--	'ROLE_OOS_SUP_ORDERS_UPLOAD')
END
GO
