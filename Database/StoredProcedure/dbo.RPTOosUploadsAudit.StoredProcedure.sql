USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTOosUploadsAudit]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 05-05-2015
-- Description:	Selects the detail for the Action Log Report.
-- Usage: EXEC [dbo].[RPTOosUploadsAudit] 3227, NULL, '2015/08/01', '2020/11/02'  adolf.mapadimeng@treasury.gov.za
-- Usage: EXEC [dbo].[RPTOosUploadsAudit] 3227 
-- =============================================
CREATE  PROCEDURE [dbo].[RPTOosUploadsAudit]  
	 @LoggedUser INT = NULL 
	,@StartDate DATETIME= NULL
	,@EndDate DATETIME= NULL
	,@OoSIds varchar(max)
	,@StatusIds varchar(1000)
	,@UploadedBy varchar(max)
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		select OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason INTO #LinkOrganOfStateUser
		from MultiLinkOrganOfStateUser where UserID = @LoggedUser
		UNION
		select distinct OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason from [LinkOrganOfStateUser] where UserID = @LoggedUser
  
    DECLARE @EndDateTime DATETIME; 
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	DECLARE @OosName varchar(200);
	DECLARE @GovernmentTypeID int;

	--SET @EndDateTime = CAST(@EndDate + N'23:59:59' AS DATETIME); 
	 
    SET @UserGuidID = (SELECT UserIdentity FROM [dbo].[User] WITH(NOLOCK) WHERE [UserID] = @LoggedUser);
	 
	--SET @OosName = ( select t.Name from [LinkOrganOfStateUser]  l inner join MDGovernmentType t on t.GovernmentTypeID = l.OrganOfStateID where l.UserID  = @LoggedUser );
	SET @GovernmentTypeID = ( select OrganOfStateID from [LinkOrganOfStateUser]  l where l.UserID  = @LoggedUser );
	 -- select * from MDGovernmentType 
	 -- select * from MasterGovEmployeeDepartment 
	  

select
	g.GovernmentTypeID
	,g.Name as 'OoSName'
	, '' as 'Province'
	, '' as 'Region'
	, '' as 'UploadsCount'
	,g.Name [LegalName]
	,er.MDGovernmentTypeID
	,er.LegalName UploadedName
	,FORMAT ( cast((FilePeriod.Period + '01') as date), 'yyyy-MM-dd HH:mm:ss tt') as 'Period'
	,Files.GovernmentEmployeeFileID
	, FORMAT (Files.CreatedDate , 'yyyy-MM-dd HH:mm:ss tt') as 'CreatedDate'
	,Files.UserID as 'UploaderUserID'
	,cd.Name  as 'UploaderName'
	,cd.Surname  as 'UploaderSurname'
	,cd.Email as 'UploaderEmail'
	,cd.CellphoneNumber as 'UploaderCellphoneNumber' 
	,Files.RowsTotal
	,Files.RowsFail
	,Files.RowsProcessed
	,Files.RowsTracking
	,Files.SourceFileName
	,Files.ContentType
	,case isnull(FileStatus.FileStatus,'')
		when 'Success' then 'Success'
		when 'Completed with errors' then 'Errors'
		when '' then 'None'
		else 'Failed'
		end FileStatus
	,case isnull(FileStatus.FileStatus,'')
		when 'Success' then 3
		when 'Completed with errors' then 2
		when '' then null
		else 1
		end FileStatusValue
	,sc.Name SupplierSubType
	,DENSE_RANK() over(order by FilePeriod.Period desc) SortOrder


	from  -- CentralSupplierMaster_Prod.dbo.LinkIndicator li
	LinkIndicator li
		inner join  dbo.MDSupplierClassification c on c.SupplierClassificationID=li.SupplierClassificationID
		inner join  dbo.MDSupplierSubClassification sc on sc.SupplierSubClassificationID=li.SupplierSubClassificationID
		inner join  dbo.MDGovernmentType g on g.GovernmentTypeID=li.GovernmentTypeID
		left join  [CentralSupplierDBUploads].[dbo].GovernmentEmployer er on er.MDGovernmentTypeID=g.GovernmentTypeID
		outer apply
		(
			Select distinct 
				--f.GovernmentEmployeeFileID
				f1.Period
			from [CentralSupplierDBUploads].[dbo].GovernmentEmployeeFiles f1 
			--where f1.MDGovernmentTypeID=er.MDGovernmentTypeID
			--order by f.Period desc
		)FilePeriod
		outer apply
		(
			Select top 1
				f2.GovernmentEmployeeFileID
				,f2.Period
				,f2.CreatedDate
				,f2.UserID 
				,f2.RowsTotal
				,f2.RowsFail
				,f2.RowsProcessed
				,f2.RowsTracking
				,f2.SourceFileName
				,f2.ContentType
				,u.Email
			from [CentralSupplierDBUploads].[dbo].GovernmentEmployeeFiles f2
				inner join ContactDetails u on u.UserID = f2.UserID
			where f2.MDGovernmentTypeID=er.MDGovernmentTypeID
				and f2.Period=FilePeriod.Period
				and f2.MDGovernmentTypeID IN (select OrganOfStateID from #LinkOrganOfStateUser)
			order by f2.CreatedDate desc
		)Files
		outer apply
		(
			select top 1 mdfs1.Name [FileStatus], mdfs1.MDGovernmentEmployeeFileStatusID from [CentralSupplierDBUploads].[dbo].GovernmentEmployeeFileStatus fs1
			inner join [CentralSupplierDBUploads].[dbo].MDGovernmentEmployeeFileStatus mdfs1 on mdfs1.MDGovernmentEmployeeFileStatusID=fs1.MDGovernmentEmployeeFileStatusID
			where fs1.GovernmentEmployeeFileID=Files.GovernmentEmployeeFileID
			order by fs1.GovernmentEmployeeFileStatusID desc
		)FileStatus
		outer apply
			(
				select sc.Name [SupplierSubType] from  LinkIndicator li 
				inner join  MDSupplierSubClassification sc on sc.SupplierSubClassificationID=li.SupplierSubClassificationID
				where li.GovernmentTypeID=er.MDGovernmentTypeID
			)OoS

			/* outer apply
	 (
		select top 1 mdp.Name[Province] from LinkMasterSupplierAddress la
		inner join MasterAddress ma on ma.MasterAddressID=la.MasterAddressID
		inner join MDProvince mdp on mdp.ProvinceID=ma.ProvinceID
		where la.MasterSupplierID=a.MasterSupplierIdentificationID
			and ma.IsPreferred=1
	 )Provinces
	 */

		LEft join ContactDetails cd on cd.UserID = Files.UserID 
		where ((c.SupplierClassificationID in (6,5)))-- or sc.SupplierSubClassificationID in (15))
		--and sc.name not like 'Provincial Administration - %'
		--and sc.name not like 'National Department'
		and  Files.CreatedDate is not null
		and g.GovernmentTypeID in (                                                                                           
			select  l.OrganOfStateID																						
			from #LinkOrganOfStateUser l																					
			INNER JOIN MDGovernmentType t on t.GovernmentTypeID = l.OrganOfStateID											
			INNER JOIN #LinkOrganOfStateUser AllUsers on AllUsers.OrganOfStateID = l.OrganOfStateID						
			WHERE l.UserID = CONVERT(INT, @LoggedUser)
			 
		)
		AND (g.GovernmentTypeID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		 OR @OoSIds = null or @OoSIds = '')
	    AND (
		(    convert(date,Files.CreatedDate , 103) >= convert(date,@StartDate , 103) 
			AND convert(date,Files.CreatedDate , 103) <= convert(date,@EndDate , 103) )
			OR  COALESCE(@StartDate,@EndDate) IS NULL
		)
	    AND (FileStatus.MDGovernmentEmployeeFileStatusID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@StatusIds,','))
		OR @StatusIds = null or @StatusIds = '')
	    AND (Files.Email like '%'+ @UploadedBy +'%' OR @UploadedBy = null or @UploadedBy = '')	
END
GO
