USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[NotifyOoSDeLinkUserNotLoggedIn3Monts]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE PROCEDURE [dbo].[NotifyOoSDeLinkUserNotLoggedIn3Monts]
AS 
BEGIN
		SET NOCOUNT ON;    
		
		-- Get all the users 
		SELECT 
		    DATEDIFF(day, U.LoginTime, getdate()) AS DateExp
		   ,PH.PasswordHistoryID
		   ,C.UserID
           ,C.Name + ' ' + C.Surname as UserName
		   ,c.Email
           --,C.Email
           ,C.CellphoneNumber AS ContactNumber 
		   ,A.GovernmentTypeID AS OrganOfStateID
	    INTO #TempUsersToNotify
        FROM
            [dbo].[ContactDetails] C WITH (NOLOCK)
        INNER JOIN [dbo].[User] U WITH (NOLOCK) ON U.UserID = C.UserID
                                                   AND U.IsActive = 1
		INNER JOIN [dbo].PasswordHistory PH WITH (NOLOCK) ON U.UserID = PH.UserID
                                                   AND PH.PasswordHistoryID  = (SELECT MAX(PasswordHistoryID) FROM PasswordHistory WHERE UserID = U.UserID)
        INNER JOIN [dbo].[LinkOrganOfStateUser] LOSU ON LOSU.UserID = U.UserID
		INNER JOIN [dbo].[UserRole] URS ON URS.RoleID = LOSU.RoleID 
       	LEFT JOIN [dbo].[MDGovernmentType] A ON A.[GovernmentTypeID] = LOSU.[OrganOfStateID]
        WHERE DATEDIFF(day, U.CreateDate, getdate())  > 90 AND DATEDIFF(day, U.LoginTime, getdate())  > 90

		SELECT ROW_NUMBER() over(order by UserID) as rowNumber ,UserID, OrganOfStateID INTO #UsersToNotify FROM  #TempUsersToNotify

		DECLARE @AllowUnlink int = 0

		DECLARE @index int = 0, @max int
		SET @max = (select max(rowNumber) from #UsersToNotify)

		WHILE(@index < @max)
		BEGIN
			
			SET @index = @index + 1

			DECLARE @rowNumber int 
			DECLARE @UserIDs VARCHAR(200)  = null
			DECLARE @OrganOfState int 


		    declare @AuthIndex int =0, @AuthMax int
			SET @AuthMax = (select max(rowNumber) from #UsersToNotify)

			SELECT   @rowNumber = [rowNumber]
					,@UserIDs = UserID
					,@OrganOfState = OrganOfStateID
			From #UsersToNotify 
			WHERE @index = rowNumber


			DECLARE @Roleds INT = 0
			DECLARE @OrganOfStateID INT = 0

			SELECT
				 @OrganOfStateID = [OrganOfStateID], @Roleds = [RoleID]
			FROM
				[LinkOrganOfStateUser]
			WHERE 
				UserID = @UserIDs      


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
			            (SELECT TOP 1 UserID FROM ContactDetails WHERE Email = 'csd.reverifybatch@treasury.gov.za') AS BatchID,
						0,
						'De-Link User' as Actions,
						@UserIDs,
						@OrganOfStateID,
						[Name],
						[Surname],
						[Email],
						GETDATE(),
						STUFF((
							SELECT ',' + ltrim(str(A.RoleID))
							FROM [dbo].[UserRole] A WITH(NOLOCK)
							INNER JOIN [dbo].[LinkUserRole] B WITH(NOLOCK) ON B.[RoleID] = A.[RoleID]
										AND B.[UserID] = @UserIDs ORDER BY A.RoleID ASC
							for xml path('')
						),1,1,'') AS Roles_
		FROM ContactDetails 
		WHERE UserID = @UserIDs
	    ------------------------------------------------------------------

		EXEC DeleteLinkOrganOfStateUser  @UserID = @UserIDs
		
		DELETE FROM LinkUserRole WHERE RoleID = @Roleds AND UserID = @UserIDs

		EXEC DeleteOosOnboardingLinkUserRoles  @UserID = @UserIDs
		  		   

  END

		IF OBJECT_ID('tempdb..#TempUsersToNotify') IS NOT NULL
					DROP TABLE #TempUsersToNotify;
		IF OBJECT_ID('tempdb..#UsersToNotify') IS NOT NULL
					DROP TABLE #UsersToNotify;
		
END
GO
