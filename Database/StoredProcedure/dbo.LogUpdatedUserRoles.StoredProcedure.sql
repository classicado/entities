USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LogUpdatedUserRoles]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 2023/02/12
-- Description:	Log Updated User Roles
-- =============================================
CREATE PROCEDURE [dbo].[LogUpdatedUserRoles] 
	 @TargetUserId INT
	,@PrimaryUserID INT
	,@OosID INT
	,@assingedRoles VARCHAR(250)
	,@Action VARCHAR(250)
AS
BEGIN
	SET NOCOUNT ON;

  	IF OBJECT_ID('tempdb..#organOfStateIDs') IS NOT NULL DROP TABLE #organOfStateIDs
	CREATE TABLE #organOfStateIDs 
	(	ID int
	)

	INSERT INTO #organOfStateIDs
	select distinct [value] 
	from SPLIT_DELIMITED_STRING(
	 STUFF((SELECT ' ,' + CAST(RoleID AS VARCHAR(10)) [text()]
		     FROM LinkUserRole 
			 WHERE UserID = @TargetUserId
			 FOR XML PATH(''), TYPE)
		    .value('.','NVARCHAR(MAX)'),1,2,'')
	,',')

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
           ,[CreatedDate])
     VALUES
           (@PrimaryUserID
           ,@OosID
           ,@Action
           ,@TargetUserId
           ,@OosID
           ,(select top 1 [Name] from ContactDetails where UserID = @TargetUserId)
           ,(select top 1 [Surname] from ContactDetails where UserID = @TargetUserId)
           ,(select top 1 [Email] from ContactDetails where UserID = @TargetUserId)
           , STUFF((SELECT  ' ,' +  CAST([ID] AS VARCHAR(100)) [text()] from #organOfStateIDs
			 FOR XML PATH(''), TYPE)
		    .value('.','NVARCHAR(MAX)'),1,2,'') 
           ,GETDATE())

END
GO
