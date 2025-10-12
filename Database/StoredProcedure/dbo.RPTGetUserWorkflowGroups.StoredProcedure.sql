USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetUserWorkflowGroups]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- TEST: RPTGetUserWorkflowGroups @UserID = 2, @SelectedOoSs = '311'
CREATE     PROCEDURE [dbo].[RPTGetUserWorkflowGroups]
    @UserID INT,
    @SelectedOoSs varchar(250) null
AS


BEGIN
    SET NOCOUNT ON;
     
    -- Parse the selected OrganOfStateIds into a table variable
    DECLARE @SelectedOrganOfStateIds TABLE (OrganOfStateId INT);
    INSERT INTO @SelectedOrganOfStateIds (OrganOfStateId)
    SELECT CAST([VALUE] AS INT) 
    FROM dbo.FnSplit(@SelectedOoSs, ',')
    WHERE ISNUMERIC([VALUE]) = 1;
    
    -- Get user's allowed roles
    DECLARE @UserRoles TABLE (RoleID INT);
    INSERT INTO @UserRoles (RoleID)
    SELECT RoleID
    FROM LinkUserRole
    WHERE UserID = @UserID; 

	DECLARE @WorkflowGroup TABLE (
		WorkflowGroupId INT,
		GroupName VARCHAR(250)
	);

	-- Insert a default row
	INSERT INTO @WorkflowGroup (WorkflowGroupId, GroupName)
	VALUES (0, 'None was found');


	IF EXISTS(SELECT * FROM UserRole  ur
				inner join LinkUserRole lur
				on ur.RoleID = lur.RoleID
				where lur.UserID = @UserId
				and ur.EventCode = 'OOS_REPORTING_USER')
	BEGIN
		-- Consider user having OOs Reporting User --
		
		   -- Insert data from your main query into the table variable
		INSERT INTO @WorkflowGroup (WorkflowGroupId, GroupName)
		SELECT DISTINCT wg.WorkflowGroupId, wg.GroupName
		FROM WorkflowGroup wg
		INNER JOIN @SelectedOrganOfStateIds soos 
			ON wg.OrganOfStateId = soos.OrganOfStateId
		INNER JOIN LinkOrganOfStateRoleWorkflowGroup losrwg 
			ON losrwg.OrganOfStateId = wg.OrganOfStateId
		WHERE EXISTS (
			SELECT 1
			FROM dbo.FnSplit(wg.RolesIds, ',') wgr
			INNER JOIN @UserRoles ur ON ur.RoleID = CAST(wgr.[VALUE] AS INT)
			WHERE ISNUMERIC(wgr.[VALUE]) = 1
		)
		ORDER BY wg.GroupName ASC;
	
	END
	ELSE
	BEGIN

		-- Common WorkflowGroups between the one in Support page for userdetails (MURGetUserDetails) and the recent one above.

			INSERT INTO @WorkflowGroup (WorkflowGroupId, GroupName)
		SELECT
			b.WorkflowGroupId,
			b.GroupName
		FROM LinkOrganOfStateRoleWorkflowGroup a
		INNER JOIN WorkflowGroup b ON a.WorkflowGroupId = b.WorkflowGroupId
		WHERE a.UserId = @UserID
		  AND a.OrganOfStateId IN (
				SELECT CAST([VALUE] AS INT) FROM dbo.FnSplit(@SelectedOoSs, ',')
			)

		INTERSECT

		SELECT DISTINCT wg.WorkflowGroupId, wg.GroupName
		FROM WorkflowGroup wg
		INNER JOIN @SelectedOrganOfStateIds soos ON wg.OrganOfStateId = soos.OrganOfStateId
		INNER JOIN LinkOrganOfStateRoleWorkflowGroup losrwg 
			ON losrwg.OrganOfStateId = wg.OrganOfStateId
			AND losrwg.UserId = @UserID
		WHERE EXISTS (
			SELECT 1
			FROM dbo.FnSplit(wg.RolesIds, ',') wgr
			INNER JOIN @UserRoles ur ON ur.RoleID = CAST(wgr.[VALUE] AS INT)
			WHERE ISNUMERIC(wgr.[VALUE]) = 1
		);
	END

	-- View result
	IF (SELECT COUNT(*) FROM @WorkflowGroup) > 1
	BEGIN
		DELETE FROM @WorkflowGroup
		WHERE WorkflowGroupId = 0;
	END

	SELECT WorkflowGroupId , GroupName FROM @WorkflowGroup;

END;
GO
