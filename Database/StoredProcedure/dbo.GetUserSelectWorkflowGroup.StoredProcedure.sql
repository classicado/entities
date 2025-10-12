USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserSelectWorkflowGroup]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 2022-04-21
-- Description:	Get user reporting Organ of states
-- =============================================
CREATE PROCEDURE [dbo].[GetUserSelectWorkflowGroup]
	@UserID INT = NULL,
	@RoleEventCode varchar(500)
AS
BEGIN
    SET NOCOUNT ON;

 --   SELECT ISNULL(c.WorkflowGroupIds, '')  as 'WorkflowGroupIds', OrganOfStateID
	--FROM [dbo].[ContactDetails] C WITH (NOLOCK)
	--INNER JOIN [dbo].[User] U WITH (NOLOCK) ON U.UserID = C.UserID                                                   AND U.IsActive = 1
	--LEFT JOIN [dbo].[LinkOrganOfStateUser] LOSU ON LOSU.UserID = U.UserID
	--where U.UserID = @UserID
	--and c.WorkflowGroupIds IS NOT NULL
	--and c.WorkflowGroupIds <> ''

	--union

	--SELECT ISNULL(WorkflowGroupIds,'') as 'WorkflowGroupIds',OrganOfStateID
 --   FROM [dbo].[MultiLinkOrganOfStateUser] mtl  WITH (NOLOCK)
 --   WHERE
 --       mtl.[UserID] = @UserID
	--and mtl.WorkflowGroupIds IS NOT NULL
	--and mtl.WorkflowGroupIds <> ''

	select (select 
		 CONVERT(varchar(max), a.WorkflowGroupId) + ',' AS [text()]
	from LinkOrganOfStateRoleWorkflowGroup a 
	inner join WorkflowGroup b on b.WorkflowGroupId = a.WorkflowGroupId
	where a.UserId = @UserID
	and a.RoleId = (select top 1 RoleID from UserRole where EventCode = @RoleEventCode)
	and a.OrganOfStateId = (select top 1 OrganOfStateID from LinkOrganOfStateUser where UserID = @UserID)
	FOR
    XML PATH('')) as 'WorkflowGroupIds', (select top 1 OrganOfStateID from LinkOrganOfStateUser where UserID = @UserID) as OrganOfStateID

END
GO
