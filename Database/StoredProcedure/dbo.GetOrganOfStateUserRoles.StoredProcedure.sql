USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOrganOfStateUserRoles]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE   PROCEDURE [dbo].[GetOrganOfStateUserRoles] 
	-- Add the parameters for the stored procedure here
	@UserID INT = NULL
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
		SET NOCOUNT ON;
		 
		declare @env VARCHAR(500) = '';
		 
		SET @env =  
		CASE lower(@@servername) 
			WHEN 'devcsdsqlv1\sql2012' 	THEN 'Debug-dev'
			WHEN 'testcsdsqlv1\sql2012'	THEN 'Release-Test'
			WHEN 'uatcsdsqlv1\sql2012' 	THEN 'Release-UAT'
			WHEN 'uatcsdsqlv2\sql2012'	THEN 'Release-UAT-Consumer'
			WHEN 'prodcsdsqlv1\sql2012'	THEN 'Release-PROD'
			WHEN 'prodcsdsqlv2\sql2012'	THEN 'Release-PROD-Consumer'
		END

		DECLARE @RFQModuleEnabled bit;
		SELECT @RFQModuleEnabled =  [Value] FROM [SystemConfiguration] c   WHERE c.[Key] = 'RFQ_MODULE_ENABLED' and c.[ConfigBuild] = @env
		 
		SELECT R.[RoleID]
		,R.[Name]
		,R.[Description]
		,R.[EventCode]
		,UR.[LinkUserRoleID]
		,R.[IsSupplierRole]
		,R.[IsOoSRole]
		, CAST((CASE WHEN UR.[LinkUserRoleID] IS NULL THEN
			0
		ELSE 
			1 
		END) AS BIT) AS [IsAssigned] 
		FROM [UserRole] R WITH(NOLOCK)
		LEFT JOIN (SELECT LUR.[RoleID]
		,LUR.[LinkUserRoleID]
		FROM [LinkUserRole] LUR WITH(NOLOCK)
		WHERE LUR.[UserID] = @UserID) UR
		ON UR.[RoleID] = R.[RoleID] 
		WHERE R.[IsActive] = 1
		AND (R.[EventCode] LIKE 'ROLE_ORGANSOS_SYSTEM'
		OR R.[EventCode]   LIKE 'ROLE_ORGANSOS_SECONDARY'
		OR R.[EventCode]   LIKE 'ROLE_ORGANSOS_MAIN'
		OR R.[EventCode] LIKE 'ROLE_OOS_SUPPLIER_USER'
		OR R.[EventCode] LIKE 'ROLE_SUPPORT'
		OR R.[EventCode] LIKE 'ROLE_OOS_GOVEMP_UPLOAD' 
		OR R.[EventCode] LIKE 'ROLE_OOS_GOVEMP_UPLOAD_ESCALATION' 
		OR R.[EventCode] LIKE 'OOS_REPORTING_USER'
		OR R.[EventCode] LIKE 'ROLE_OOS_QUESTIONNAIRE_CREATOR'
		OR R.[EventCode] LIKE 'ROLE_OOS_QUESTIONNAIRE_AUTHORISER'
		OR R.[EventCode] LIKE 'ROLE_OOS_VERIFICATION_CREATOR'
		OR R.[EventCode] LIKE 'ROLE_OOS_VERIFICATION_AUTHORISER'
		OR R.[EventCode] LIKE 'ROLE_OOS_VERIFICATION_ESCALATOR'
		OR R.[EventCode] LIKE 'ROLE_OOS_CATALOGER'
		--OR R.[EventCode] LIKE 'ROLE_OOS_RFQ_DISTRIBUTOR' --For testing purpose --hide for now
		--OR R.[EventCode] LIKE 'ROLE_OOS_RFQ_AUTHORISER' --For testing purpose --hide for now
		
		)
		ORDER BY R.[Name]
END
GO
