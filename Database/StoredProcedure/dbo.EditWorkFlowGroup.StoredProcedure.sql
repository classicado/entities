USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[EditWorkFlowGroup]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[EditWorkFlowGroup]
	@UserId INT,
	@GroupName varchar(500),
	@RolesIds varchar(50),
	@UserOoSId int = null,
	@WorkflowGroupId int
AS
BEGIN

	Declare @CreatedUserOoSId int;

	SELECT top 1 @CreatedUserOoSId = [OrganOfStateID]      
	FROM
        [LinkOrganOfStateUser]
	WHERE 
        UserID = @UserId

	update [dbo].[WorkflowGroup] 
		  set [GroupName] = @GroupName,
			  [RolesIds] = @RolesIds,
			  [EditDate] = Getdate(),
			  [EditUserId] = @UserId,
			  OrganOfStateId = (case when @UserOoSId is null	
				  then @CreatedUserOoSId else @UserOoSId end)

	Where WorkflowGroupId = @WorkflowGroupId
End
GO
