USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UnlinkWorkflowGroup]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[UnlinkWorkflowGroup]
	@UserId INT,
	@WorkflowGroupId int
AS
BEGIN

	update [dbo].[WorkflowGroup] 
		  set 
			  [RolesIds] = '',
			  [EditDate] = Getdate(),
			  [EditUserId] = @UserId
	Where WorkflowGroupId = @WorkflowGroupId

	--update e
	--set e.WorkflowGroupIds = (STUFF((SELECT ', ' + CAST(g.[WorkflowGroupId]  AS VARCHAR(10)) [text()]
 --       	 FROM WorkflowGroup g
 --       	 WHERE g.WorkflowGroupId in (select trim(value) from SPLIT_DELIMITED_STRING(isnull(e.WorkflowGroupIds,''),','))
	--		 and g.RolesIds <> ''
 --       	 FOR XML PATH(''), TYPE)
 --      		.value('.','NVARCHAR(MAX)'),1,2,' '))
	--from ContactDetails e
	--where e.WorkflowGroupIds is not null

	delete from LinkRFQWorkflowGroup
	where WorkflowGroupId = @WorkflowGroupId

	delete from LinkOrganOfStateRoleWorkflowGroup
	where WorkflowGroupId = @WorkflowGroupId

End
GO
