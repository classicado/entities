USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MURGetUserDetailsByID]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-04-08
-- Description:	Get User to manage roles
-- =============================================
CREATE PROCEDURE [dbo].[MURGetUserDetailsByID] 
	@UserID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         C.[UserID]
        ,C.[Name]
        ,C.[Surname]
        ,C.[Email]
        ,C.[CellphoneNumber] [ContactNumber]
        ,CASE WHEN C.[SAIDNumber] IS NULL
                THEN CASE WHEN C.[ForeignIDNumber] IS NULL
                        THEN C.[ForeignPassportNumber]
                        ELSE C.[ForeignIDNumber]
                    END
                ELSE C.[SAIDNumber]
        END AS [IdentificationNumber]
        ,CASE WHEN OSU.[OrganOfStateID] IS NULL THEN 0
                ELSE OSU.[OrganOfStateID]
        END AS [OrganOfStateID]
		,
		(SELECT
			CONVERT(varchar(200), ISNULL(b.WorkflowGroupId, '')) + ',' AS [text()]
		from LinkOrganOfStateRoleWorkflowGroup a
		inner join WorkflowGroup b on a.WorkflowGroupId = b.WorkflowGroupId
		where a.UserId = @UserID
		and a.OrganOfStateId =  OSU.[OrganOfStateID]
				and a.RoleId in (select R.RoleId 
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
		OR R.[EventCode] LIKE 'ROLE_OOS_RFQ_DISTRIBUTOR' --For testing purpose
		OR R.[EventCode] LIKE 'ROLE_OOS_RFQ_AUTHORISER' --For testing purpose
		))
		ORDER BY
		b.GroupName
	FOR
		XML PATH('')) as WorkflowGroupIds
    FROM
        [dbo].[ContactDetails] C WITH (NOLOCK)
    INNER JOIN [dbo].[User] U WITH (NOLOCK) ON U.[UserID] = C.[UserID]
    LEFT JOIN [dbo].[LinkOrganOfStateUser] OSU WITH (NOLOCK) ON OSU.[UserID] = U.[UserID]
    WHERE
        C.[UserID] = @UserID
END
GO
