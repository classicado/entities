USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTMyGovernmentEmployees]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[RPTMyGovernmentEmployees]  
	 @LoggedUser INT = NULL 
	,@StartDate DATETIME= NULL
	,@EndDate DATETIME= NULL 
	,@OoSIds varchar(max)
	,@EmpID varchar(20) = null
AS
BEGIN
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;


	IF OBJECT_ID('tempdb..#LinkOrganOfStateUser') IS NOT NULL
    DROP TABLE #LinkOrganOfStateUser;

	SELECT OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason INTO #LinkOrganOfStateUser
	from MultiLinkOrganOfStateUser where UserID = @LoggedUser
	UNION
	SELECT distinct OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason from [LinkOrganOfStateUser] where UserID = @LoggedUser
  
    DECLARE @EndDateTime DATETIME; 
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	DECLARE @OosName varchar(200);
	DECLARE @GovernmentTypeID int;

	SET @EndDateTime = CAST(@EndDate + N'23:59:59' AS DATETIME); 
	 
    SET @UserGuidID = (SELECT UserIdentity FROM [dbo].[User] WITH(NOLOCK) WHERE [UserID] = @LoggedUser);
	 
	--SET @OosName = ( SELECT t.Name from [LinkOrganOfStateUser]  l inner join MDGovernmentType t on t.GovernmentTypeID = l.OrganOfStateID where l.UserID  = @LoggedUser );
	--SET @GovernmentTypeID = ( SELECT OrganOfStateID from [LinkOrganOfStateUser]  l where l.UserID  = @LoggedUser );
	 
	 SELECT  
		vGovEmp.SupplierNumber
		,vGovEmp.Name
		,vGovEmp.Surname
		,vGovEmp.SAIDNumber
		,vGovEmp.[MDName] AS [GovernmentType]
		,vGovEmp.LegalName
		,Format(vGovEmp.CreatedDate, 'yyyy-MM-dd HH:mm:ss tt') As 'CreatedDate'
		,vGovEmp.Department
		,STUFF(( SELECT mt.Name + ',' 
				from
					 MasterOwnership mo
					 INNER JOIN [MasterOwnershipDirectorType] modt on mo.MasterOwnershipID = modt.MasterOwnershipID
					 INNER JOIN [MDDirectorType] mt on mt.DirectorTypeID = modt.DirectorTypeID
				where mo.MasterOwnershipID = vGovEmp.MasterOwnershipID
				FOR XML PATH(''),TYPE).value('(./text())[1]','VARCHAR(MAX)')
				,1,0,'') as DirectorType
		,mo.OwnershipPercentage
		,vGovEmp.[SupplierSubClassification] as SupplierSubT
		,vGovEmp.GovernmentTypeID
		/*vGovEmp.SupplierNumber
		,vGovEmp.IsActive
		
		,vGovEmp.EditDate
		,vGovEmp.SupplierInactiveReason
		,vGovEmp.LegalName
		,vGovEmp.TradingName
		,vGovEmp.[SupplierClassification]
		,vGovEmp.SupplierClassificationID
		,vGovEmp.[SupplierSubClassification]
		,vGovEmp.SupplierSubClassificationID
		,vGovEmp.[GovernmentType]
		,vGovEmp.GovernmentTypeID
		,vGovEmp.MasterOwnershipID
		,vGovEmp.FlagValue
		,vGovEmp.[FlagName]
		,convert(date,vGovEmp.LastValidationDate) [LastValidationDate]
		,vGovEmp.Department
		,vGovEmp.Name
		,vGovEmp.Surname
		,vGovEmp.SAIDNumber
		,vGovEmp.IsActive [DirectorIsActive]
		,vGovEmp.EditDate [DirectorEditDate]
		,vGovEmp.Province */
     FROM vSupplierDirectorFlag vGovEmp
	 INNER JOIN [MasterOwnership] mo on mo.MasterOwnershipID = vGovEmp.MasterOwnershipID 
	 --INNER JOIN ContactDetails CD ON CD.SAIDNumber = vGovEmp.SAIDNumber
	-- INNER JOIN LinkOrganOfStateUser LOS ON LOS.UserID = CD.UserID
	-- INNER JOIN MDGovernmentType GT ON GT.GovernmentTypeID = LOS.OrganOfStateID  
	-- inner join [CentralSupplierDBUploads].[dbo].[GovernmentEmployeeDPSADepartment] d on d.DepartmentName = vGovEmp.Department
	-- inner join MDGovernmentType GT on d.DepartmentCode = GT.DPSAdepartmentCode
    where (vGovEmp.MDGovernmentTypeID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		 OR @OoSIds = null or @OoSIds = '')
	and (vGovEmp.SAIDNumber = @EmpID or @EmpID IS NULL or @EmpID = '')
	AND NOT (vGovEmp.SupplierClassificationID = 4 AND vGovEmp.SupplierSubClassificationID = 15)
	AND vGovEmp.SupplierClassificationID NOT IN (6,5) 	
	order by vGovEmp.SupplierNumber
END
GO
