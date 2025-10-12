USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetContactDetailsByOrganOfState]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 24-February-2016
-- Description:	Gets a list of user details by Organ of State
-- Usage:		EXEC [dbo].[GetContactDetailsByOrganOfState] 4
-- =============================================
CREATE PROCEDURE [dbo].[GetContactDetailsByOrganOfState]
    @OrganOfStateID INT
AS
BEGIN
    SET NOCOUNT ON;
	
	SELECT
            CD.[ContactDetailsID]
           ,CD.[UserID]
           ,CD.[Email]
           ,CD.[Name]
           ,CD.[Surname]
           ,CD.[CellphoneNumber]
		   ,CD.[IDTypeID]
		   ,MDIT.[Name] [IDType]
		   ,CD.[SAIDNumber]
		   ,CD.[ForeignIDNumber]
		   ,CD.[ForeignPassportNumber]
		   ,CD.[WorkPermit]
           ,CD.[CreatedUserID]
           ,CD.[CreateDate]
           ,CD.[EditUserID]
           ,CD.[EditDate]
		   ,U.[IsActive]
			,(SELECT  UR.Name + ', ' AS [text()]
			FROM UserRole UR INNER JOIN LinkUserRole L ON L.RoleID = UR.RoleID AND L.UserID = U.UserID 
			ORDER BY UR.RoleID
			For XML PATH ('')) AS UserRoles
			,
			--(SELECT wfg.GroupName  + ', ' AS [text()]
			--FROM workflowgroup wfg 
			--where wfg.WorkflowGroupId IN (select [value] from SPLIT_DELIMITED_STRING(CD.WorkflowGroupIds, ',') )
			--ORDER BY wfg.GroupName
			--For XML PATH ('')) AS WorkflowGroups
			--,
			(SELECT
				b.GroupName + ', ' AS [text()]
			 from LinkOrganOfStateRoleWorkflowGroup a
			 inner join WorkflowGroup b on a.WorkflowGroupId = b.WorkflowGroupId
			 where a.UserId = CD.UserID
			 and a.OrganOfStateId =  LSU.[OrganOfStateID]
             ORDER BY
                b.GroupName
            FOR
             XML PATH('')) AS WorkflowGroups
	FROM
        [dbo].[ContactDetails] CD WITH(NOLOCK)
	INNER JOIN [dbo].[LinkOrganOfStateUser] LSU WITH(NOLOCK) ON CD.UserID = LSU.UserID AND LSU.OrganOfStateID = @OrganOfStateID
	INNER JOIN [dbo].[MDIDType] MDIT WITH (NOLOCK) ON MDIT.IDTypeID = cd.IDTypeID
	INNER JOIN [dbo].[User] U WITH (NOLOCK) ON U.UserID = CD.UserID
	LEFT JOIN MultiLinkOrganOfStateUser mlt on mlt.OrganOfStateID  = LSU.OrganOfStateID and mlt.UserID = U.UserID
	ORDER BY
		[Name];
END
GO
