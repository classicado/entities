USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQAuthoriserBidOfficeContact]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Abram Mmako
-- Create date: 12/11/2021
-- Description:	
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[GetRFQAuthoriserBidOfficeContact] --3584
    @RFQID int
 AS 
 BEGIN
	SET NOCOUNT ON;

	begin transaction

	declare @RFQOganOfStateId int;
	select top 1 @RFQOganOfStateId = t.OOSPublisherID 
	from RFQ t
	where t.RFQID = @RFQID

------------------------Get all authoriser ids that are the same group as RFQ----------------------------

		--Declare @RFQWorkflowGroups varchar(max) = '';
  --      SELECT @RFQWorkflowGroups =
		--	(SELECT
		--		  convert(varchar(max), workflowgroupId) + ', ' AS [text()]
		--		from workflowgroup 
		--		where workflowgroupId in (select trim(value) from SPLIT_DELIMITED_STRING(
		--		(SELECT (ISNULL( ','+ml.WorkflowGroupIds+',', '') + ISNULL(','+CC.WorkflowGroupIds+',', '')) + ',' AS [text()]
  --      FROM
  --          [dbo].[ContactDetails] CC WITH (NOLOCK)
  --      LEFT JOIN [dbo].[LinkOrganOfStateUser] LOSU ON LOSU.UserID = CC.UserID
		--LEFT JOIN [dbo].[MDGovernmentType] A ON A.[GovernmentTypeID] = LOSU.[OrganOfStateID]
		--LEFT JOIN MultiLinkOrganOfStateUser ml on  ml.OrganOfStateID = LOSU.[OrganOfStateID]
  --      WHERE
		--LOSU.OrganOfStateID = @RFQOganOfStateId
		--or ml.OrganOfStateID = @RFQOganOfStateId
		--		 FOR
  --      XML PATH(''))
		--		,', '))
  --           ORDER BY
  --              GroupName
  --          FOR
  --           XML PATH('')) 


	declare @RFQWorkflowGroupIds table 
	(
		workflowGroupId int
	)
	insert into @RFQWorkflowGroupIds(workflowGroupId)
	select l.WorkflowGroupId 
	from LinkRFQWorkflowGroup l
	inner join WorkflowGroup w on l.WorkflowGroupId = w.WorkflowGroupId
	where RFQID = @RFQID
	and w.OrganOfStateId = @RFQOganOfStateId
	--select trim(value) from SPLIT_DELIMITED_STRING( @RFQWorkflowGroups,', ')

	declare @AuthoriserUserIds table 
	(
		UserID int
	);
	declare @AuthoriserTable table 
	(
		RowID int,
		EmailAddress varchar(500),
		[Name] varchar(100),
		Surname varchar(100),
		OosName varchar(100),
		UserID int,
		unique clustered(RowID)
	);
	 
	  insert into @AuthoriserTable(RowID,EmailAddress,Name,Surname,OosName,UserID)
	  select distinct
	  ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID,
	  MC.EmailAddress,
	  MC.[Name],
	  MC.Surname,
	  t.[Name] as OosName,
	  CD.UserID
	  from LinkMasterContactType lmc
	  inner join 
	  MasterContact MC on MC.MasterContactID = lmc.MasterContactID 
	  inner join 
	  ContactDetails CD on CD.Email = mc.EmailAddress
	  inner join 
	  [dbo].[LinkOrganOfStateUser]  OOS on OOS.UserID =  CD.UserID
	  inner join 
	  [dbo].[MDGovernmentType] t on t.GovernmentTypeID = OOS.OrganOfStateID
	  inner join
	  [dbo].[LinkUserRole] ur on ur.UserID = OOS.UserID
	  inner join 
	  [dbo].[MDContactType] TP on TP.ContactTypeID = lmc.ContactTypeID
	  where TP.EventCode = 'TYPE_BID_OFFICE' 
	  and ur.RoleID = (select top 1 ur.RoleID from ContactDetails c
					 inner join LinkUserRole lur on lur.UserID = c.UserID
					 inner join UserRole ur on ur.RoleID = lur.RoleID
					 where Email = MC.EmailAddress
					 and ur.EventCode = 'ROLE_OOS_RFQ_AUTHORISER')
	  order by MC.EmailAddress

	DECLARE @RowID INT = 1;
	DECLARE @RowCnt BIGINT = 0;
	-- get a count of total rows to process 
	SELECT @RowCnt = COUNT(0) FROM @AuthoriserTable;
 
	WHILE @RowID <= @RowCnt
	BEGIN

		Declare @AuthoriserUserID int;
		select top 1 @AuthoriserUserID = UserID from @AuthoriserTable
		where RowID = @RowID
		
			declare @AuthoriserWorkflowGroupIds table 
			(
				workflowGroupId int
			)
			insert into @AuthoriserWorkflowGroupIds(workflowGroupId)
			select WorkflowGroupId 
			from  LinkOrganOfStateRoleWorkflowGroup
			where UserID = @AuthoriserUserID
		    and OrganOfStateId = @RFQOganOfStateId

        if exists(select top 1 a.workflowGroupId 
				 from @AuthoriserWorkflowGroupIds a
				 inner join @RFQWorkflowGroupIds b on a.workflowGroupId = b.workflowGroupId )
		begin
			 insert into @AuthoriserUserIds(UserID)
			 values (@AuthoriserUserID)
		end

		delete from @AuthoriserWorkflowGroupIds

	    SET @RowID = @RowID + 1
    END

------------------------end----------------------------

	  select distinct
	  MC.EmailAddress,
	  MC.[Name],
	  MC.Surname,
	  t.[Name] as OosName,
	  CD.UserID
	  from LinkMasterContactType lmc
	  inner join 
	  MasterContact MC on MC.MasterContactID = lmc.MasterContactID 
	  inner join 
	  ContactDetails CD on CD.Email = mc.EmailAddress
	  inner join 
	  [dbo].[LinkOrganOfStateUser]  OOS on OOS.UserID =  CD.UserID
	  inner join 
	  [dbo].[MDGovernmentType] t on t.GovernmentTypeID = OOS.OrganOfStateID
	  inner join
	  [dbo].[LinkUserRole] ur on ur.UserID = OOS.UserID
	  inner join
	  [dbo].[MDContactType] TP on TP.ContactTypeID = lmc.ContactTypeID
	  where TP.EventCode = 'TYPE_BID_OFFICE' 
	  and ur.RoleID = (select top 1 ur.RoleID from ContactDetails c
					 inner join LinkUserRole lur on lur.UserID = c.UserID
					 inner join UserRole ur on ur.RoleID = lur.RoleID
					 where Email = MC.EmailAddress
					 and ur.EventCode = 'ROLE_OOS_RFQ_AUTHORISER')
	  and t.GovernmentTypeID = @RFQOganOfStateId
      and	(    
				(SELECT 
						 convert(varchar(max), ISNULL(aa.WorkflowGroupId,'')) + ', ' AS [text()]
				   from LinkOrganOfStateRoleWorkflowGroup aa
				   inner join UserRole urr on urr.RoleID = aa.RoleId
				   where aa.UserID = CD.UserID
				   and aa.OrganOfStateId = OOS.OrganOfStateID
				   and urr.EventCode = 'ROLE_OOS_RFQ_AUTHORISER'
					FOR
					 XML PATH('')) is null -- has no workflow assigned
			 
			 OR
					(SELECT 
						 convert(varchar(max), ISNULL(aa.WorkflowGroupId,'')) + ', ' AS [text()]
				   from LinkOrganOfStateRoleWorkflowGroup aa
				   inner join UserRole urr on urr.RoleID = aa.RoleId
				   where aa.UserID = CD.UserID
				   and aa.OrganOfStateId = OOS.OrganOfStateID
				   and urr.EventCode = 'ROLE_OOS_RFQ_AUTHORISER'
					FOR
					 XML PATH('')) = '' -- has no workflow assigned

			)
	  union
	  select distinct
	  MC.EmailAddress,
	  MC.[Name],
	  MC.Surname,
	  t.[Name] as OosName,
	  CD.UserID
	  from LinkMasterContactType lmc
	  inner join 
	  MasterContact MC on MC.MasterContactID = lmc.MasterContactID 
	  inner join 
	  ContactDetails CD on CD.Email = mc.EmailAddress
	  inner join 
	  [dbo].[LinkOrganOfStateUser]  OOS on OOS.UserID =  CD.UserID
	  inner join 
	  [dbo].[MDGovernmentType] t on t.GovernmentTypeID = OOS.OrganOfStateID
	  inner join
	  [dbo].[LinkUserRole] ur on ur.UserID = OOS.UserID
	  inner join
	  [dbo].[MDContactType] TP on TP.ContactTypeID = lmc.ContactTypeID
	  where TP.EventCode = 'TYPE_BID_OFFICE' 
	  and ur.RoleID = (select top 1 ur.RoleID from ContactDetails c
					 inner join LinkUserRole lur on lur.UserID = c.UserID
					 inner join UserRole ur on ur.RoleID = lur.RoleID
					 where Email = MC.EmailAddress
					 and ur.EventCode = 'ROLE_OOS_RFQ_AUTHORISER')
	  and CD.UserID in (select distinct UserID from @AuthoriserUserIds)
	  order by MC.EmailAddress

  commit transaction
END
GO
