USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RemoveUserRoleLinkManageOos]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE PROCEDURE [dbo].[RemoveUserRoleLinkManageOos]
(
		@RemoverUserID int,
		@UserID int
)
AS 

BEGIN
		  SET NOCOUNT ON;    
		
	
		  DECLARE @Roleds INT = 0
		  DECLARE @OrganOfStateID INT = 0
		  DECLARE @RemoveOrganOfStateID INT = 0

		  SELECT
				 @RemoveOrganOfStateID = [OrganOfStateID]
		  FROM
				[LinkOrganOfStateUser]
		  WHERE 
				UserID = @RemoverUserID      


		  SELECT
				 @OrganOfStateID = [OrganOfStateID], @Roleds = [RoleID]
		  FROM
				[LinkOrganOfStateUser]
		  WHERE 
				UserID = @UserID      


		  --------------------------------------------------------------------
		  --Log the data being de linked
          INSERT INTO [dbo].[ManageUserRoleLog]
					   ([UserID]
					   ,[OosOrganID]
					   ,[ActionDescription]
					   ,[DeLinkedUserID]
					   ,[DeLinkOosOrganID]
					   ,[Name]
					   ,[Surname]
					   ,[Email]
					   ,[CreatedDate]
					   ,[RoleDetailsID])
		   	SELECT
			            @RemoverUserID,
						@RemoveOrganOfStateID,
						'De-Link User' as Actions,
						@UserID,
						@OrganOfStateID,
						[Name],
						[Surname],
						[Email],
						GETDATE(),
						STUFF((
							SELECT ',' + ltrim(str(A.RoleID))
							FROM [dbo].[UserRole] A WITH(NOLOCK)
							INNER JOIN [dbo].[LinkUserRole] B WITH(NOLOCK) ON B.[RoleID] = A.[RoleID]
										AND B.[UserID] = @UserID ORDER BY A.RoleID ASC
							for xml path('')
						),1,1,'') AS Roles_
				FROM ContactDetails 
				WHERE UserID = @UserID
	    ------------------------------------------------------------------
		
END
GO
