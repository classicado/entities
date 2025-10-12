USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CreatWorkFlowGroup]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[CreatWorkFlowGroup]
	@UserId INT,
	@GroupName varchar(500),
	@RolesIds varchar(50),
	@RoleSource varchar(50),
	@UserOoSId int = null
AS
BEGIN

	Declare @CreatedUserOoSId int;

	SELECT top 1 @CreatedUserOoSId = [OrganOfStateID]      
	FROM
        [LinkOrganOfStateUser]
	WHERE 
        UserID = @UserId

INSERT INTO [dbo].[WorkflowGroup]
           ([GroupName]
           ,[RolesIds]
           ,[EditDate]
           ,[CreateDate]
           ,[EditUserId]
           ,[CreateUserId]
           ,[Deleted]
           ,[IsActive]
		   ,[OrganOfStateId]
		   ,[RoleSource]
		   ,[CreatedUserOrganOfStateId])
     VALUES
           (@GroupName
           ,@RolesIds
           ,Null
           ,GETDATE()
           ,NULL
           ,@UserId
           ,0
           ,1
		   ,(case when @UserOoSId is null	
				  then @CreatedUserOoSId else @UserOoSId end)
		   ,@RoleSource
		   ,@CreatedUserOoSId)
End
GO
