USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LogUpdatedUserRolesFromSupport]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 2023/02/12
-- Description:	Log Updated User Roles
-- =============================================
CREATE PROCEDURE [dbo].[LogUpdatedUserRolesFromSupport] 
	 @TargetUserId INT
	,@PrimaryUserID INT
	,@OosID INT
AS
BEGIN
	SET NOCOUNT ON;

	declare @UserCurrentOoStateIds varchar(100)  = null;

	select @UserCurrentOoStateIds = STUFF((SELECT ' ,' + CAST(RoleID AS VARCHAR(10)) [text()]
		     FROM LinkUserRole 
			 WHERE UserID = @TargetUserId
			 FOR XML PATH(''), TYPE)
		    .value('.','NVARCHAR(MAX)'),1,2,'')

	INSERT INTO [dbo].[ManageUserRoleLog]
           ([UserID]
           ,[OosOrganID]
           ,[ActionDescription]
		   ,[TargetUserId]
		   ,[TargetOosId]
           ,[Name]
           ,[Surname]
           ,[Email]
           ,[RoleDetailsID]
           ,[CreatedDate]
		   ,[UserLastLoginDate]
		   ,[DeLinkedUserID])
     VALUES
           (@PrimaryUserID
           ,@OosID
           ,(case when @UserCurrentOoStateIds is null or @UserCurrentOoStateIds = ''
				  then 'De-Link User'
				  else 'Updated' end)
           ,@TargetUserId
           ,@OosID
           ,(select top 1 [Name] from ContactDetails where UserID = @TargetUserId)
           ,(select top 1 [Surname] from ContactDetails where UserID = @TargetUserId)
           ,(select top 1 [Email] from ContactDetails where UserID = @TargetUserId)
           , STUFF((SELECT ' ,' + CAST(RoleID AS VARCHAR(10)) [text()]
		     FROM LinkUserRole 
			 WHERE UserID = @TargetUserId
			 FOR XML PATH(''), TYPE)
		    .value('.','NVARCHAR(MAX)'),1,2,'')
           ,GETDATE()
		   ,(case when @UserCurrentOoStateIds is null or @UserCurrentOoStateIds = ''
				  then (select top 1 TokenCreatedDateTime from UserLogin where UserID = @TargetUserId)
				  else null end)
		   ,@TargetUserId)
END
GO
