USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetWorkflowgGroupList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Author:		Abram Chesa Mmako
-- Create date: 20-04-2022
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[GetWorkflowgGroupList]
(
	@searchGroupName varchar(50),
	@UserId int,
	@SearchRolesIds varchar(100) = ''
)
AS
BEGIN
	SET NOCOUNT ON;

	Declare @UserOoSId int;
	SELECT top 1 @UserOoSId = [OrganOfStateID]      
	FROM
        [LinkOrganOfStateUser]
	WHERE 
        UserID = @UserId

	-----Get workflow ids that match the selected roles---------------------

	IF OBJECT_ID('tempdb..#FoundWorkflowGroupsIDs') IS NOT NULL DROP TABLE #FoundWorkflowGroupsIDs
	CREATE TABLE #FoundWorkflowGroupsIDs 
	(	
		WorkflowGroupId int
	)

  	IF OBJECT_ID('tempdb..#WorkflowGroupsIDs') IS NOT NULL DROP TABLE #WorkflowGroupsIDs
	CREATE TABLE #WorkflowGroupsIDs 
	(	RowID int, 
		WorkflowGroupId int,
		RolesIds varchar(max)
	   unique clustered(RowID)
	)

	INSERT INTO #WorkflowGroupsIDs
	SELECT ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID,
			WorkflowGroupId,
			RolesIds
	FROM WorkflowGroup WITH(NOLOCK)


	DECLARE @RowID INT = 1;
	DECLARE @RowCnt BIGINT = 0;
	-- get a count of total rows to process 
	SELECT @RowCnt = COUNT(0) FROM #WorkflowGroupsIDs;
 
	WHILE @RowID <= @RowCnt
	BEGIN
			Declare @RolesIds varchar(max);

			select @RolesIds = RolesIds 
					from #WorkflowGroupsIDs
					where RowID = @RowID

		If Exists(select 1  
					from SPLIT_DELIMITED_STRING(@RolesIds,',') a
					inner join SPLIT_DELIMITED_STRING(@SearchRolesIds,',') b on a.VALUE =b.VALUE )
		Begin
		   --Store existing workflow Id
			Declare @wfgId int;
			select top 1 @wfgId = WorkflowGroupId 
			from #WorkflowGroupsIDs
			where RowID = @RowID

			Insert into #FoundWorkflowGroupsIDs (WorkflowGroupId)
			values (@wfgId)

		end
	
	  SET @RowID = @RowID + 1
	END

	------------------------------------------------------------------------

	select GroupName,
		   (select c.Email from ContactDetails c where c.UserID = t.CreateUserId) as CreatedBy,
			t.CreateDate,
			(select c.Email from ContactDetails c where c.UserID = t.EditUserId) as EditedBy,
				t.EditDate,
				STUFF((SELECT ', ' + CAST(r.Name AS VARCHAR(250)) [text()]
				FROM UserRole r 
				WHERE r.RoleID in (select [Value] from  SPLIT_DELIMITED_STRING(t.RolesIds, ','))
				FOR XML PATH(''), TYPE)
			.value('.','NVARCHAR(MAX)'),1,2,' ') Roles,
			t.WorkflowGroupId
	from WorkflowGroup t
	where (LOWER([GroupName]) LIKE '%' + LOWER(@searchGroupName) + '%' or @searchGroupName = '')
	and (OrganOfStateId  = @UserOoSId or @UserOoSId IS NULL)
	and (t.WorkflowGroupId in (select WorkflowGroupId from #FoundWorkflowGroupsIDs) or @SearchRolesIds = '' )
	order by t.CreateDate desc
END
GO
