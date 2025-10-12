USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTUploadGovernmentEmployeesFile]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--USE [CentralSupplierDBNew]
--GO
--/****** Object:  StoredProcedure [dbo].[RPTUploadGovernmentEmployeesFile]    Script Date: 2023/09/17 22:43:22 ******/
--SET ANSI_NULLS ON
--GO
--SET QUOTED_IDENTIFIER ON
--GO
-- [dbo].[RPTUploadGovernmentEmployeesFile] 3227
CREATE  PROCEDURE [dbo].[RPTUploadGovernmentEmployeesFile] --[dbo].[RPTUploadGovernmentEmployeesFile] 2289,null,null,'32,100,101',''
	 @LoggedUser INT = NULL 
	,@StartDate DATETIME= NULL
	,@EndDate DATETIME= NULL 
	,@OoSIds varchar(max)
	,@empId varchar(100)	
AS
 
BEGIN
SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;
 
	CREATE TABLE #tempTable (
    OosName varchar(500),
	EmployeeNumber varchar(500), 
	ID varchar(500),
	Initials varchar(500),
	[Name] varchar(500),
	Surname varchar(500),
	JobTitle varchar(500),
	RelationshipCode varchar(500),
	StartDate varchar(500) null,
	EndDate varchar(500) null
    );
 
 
SELECT ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID,[VALUE] AS OosID 
INTO #OosIDTable
FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,',')
 
 
DECLARE @RowID INT = 1;
DECLARE @RowCnt BIGINT = 0;
-- get a count of total rows to process 
SELECT @RowCnt = COUNT(0) FROM #OosIDTable;
WHILE @RowID <= @RowCnt
BEGIN
		Declare @OosId int;
		--Geet oosid
		   select @OosId = OosID  
			from #OosIDTable
			where RowID = @RowID
 
		DECLARE @l nvarchar(max)  =  (
		select top 1  FileContent
		FROM [CentralSupplierDBUploads].[dbo].[GovernmentEmployeeFiles] f 
		where f.MDGovernmentTypeID = @OosId
		--in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		--		 OR @OoSIds = null or @OoSIds = '')
		order by f.CreatedDate DESC	
	 )
 
	 DECLARE @oosName nvarchar(max)  = (select top 1 [dbo].[fn_ExtractSubString](val,3,'|')
									FROM  [dbo].[FTSCSDSplit](@l,CHAR(10)) )
;WITH cte as (
		select  
	 --[dbo].[fn_ExtractSubString](val,1,'|') as 'LineType'
	--,[dbo].[fn_ExtractSubString](val,2,'|') as 'Count'	 
	 [dbo].[fn_ExtractSubString](val,3,'|') COLLATE Latin1_General_CI_AS as 'EmployeeNumber'
	,[dbo].[fn_ExtractSubString](val,4,'|')  COLLATE Latin1_General_CI_AS as 'ID'
	,[dbo].[fn_ExtractSubString](val,5,'|') COLLATE Latin1_General_CI_AS as 'Initials'
	,[dbo].[fn_ExtractSubString](val,6,'|') COLLATE Latin1_General_CI_AS as 'Name'
	,[dbo].[fn_ExtractSubString](val,7,'|') COLLATE Latin1_General_CI_AS as 'Surname'
	,[dbo].[fn_ExtractSubString](val,8,'|') COLLATE Latin1_General_CI_AS as 'JobTitle'
	,[dbo].[fn_ExtractSubString](val,9,'|') COLLATE Latin1_General_CI_AS as 'RelationshipCode'
	,[dbo].[fn_ExtractSubString](val,10,'|') COLLATE Latin1_General_CI_AS as 'StartDate'
	,[dbo].[fn_ExtractSubString](val,11,'|') COLLATE Latin1_General_CI_AS as 'EndDate'  
	FROM  [dbo].[FTSCSDSplit]( @l,CHAR(10)) 
	WHERE id  > 1 
	) 
	INSERT INTO #tempTable
	select 
	@oosName as OosName,
	EmployeeNumber, 
	ID,
		Initials,
		cte.Name,
		Surname,
	JobTitle,
		  CONCAT(cte.RelationshipCode ,' - ' COLLATE Latin1_General_CI_AS,r.Name) as 'Relationship Code',
		  StartDate ,
		  EndDate 
	from cte 
	left join [CentralSupplierDBUploads].[dbo].[MDRelationship] r on 
	r.Code  COLLATE Latin1_General_CI_AS = cte.[RelationshipCode] COLLATE Latin1_General_CI_AS
	where (ID COLLATE Latin1_General_CI_AS = @empId or @empId = '' or @empId IS NULL) 
   SET @RowID = @RowID + 1 
END
 
 
drop table  #OosIDTable
	select 
		    OosName,
	EmployeeNumber, 
	ID,
	Initials,
	[Name],
	Surname,
	JobTitle,
	RelationshipCode as 'Relationship Code',
	StartDate,
	EndDate
	from #tempTable
 
 
drop table  #tempTable
 
END
GO
