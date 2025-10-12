USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTMyGovernmentEmployeesCount]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE PROCEDURE [dbo].[RPTMyGovernmentEmployeesCount]  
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

	SELECT OrganOfStateID,UserID,RoleID  INTO #LinkOrganOfStateUser
	FROM MultiLinkOrganOfStateUser WITH(NOLOCK) WHERE UserID = @LoggedUser
	UNION
	SELECT DISTINCT OrganOfStateID,UserID,RoleID  from [LinkOrganOfStateUser] WITH(NOLOCK) WHERE UserID = @LoggedUser
  
    DECLARE @EndDateTime DATETIME; 
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	DECLARE @OosName varchar(200);
	DECLARE @GovernmentTypeID int;

	SET @EndDateTime = CAST(@EndDate + N'23:59:59' AS DATETIME); 
	 
    SET @UserGuidID = (SELECT UserIdentity FROM [dbo].[User] WITH(NOLOCK) WHERE [UserID] = @LoggedUser);
	 
	IF OBJECT_ID('tempdb..#DepartmentCount') IS NOT NULL
    DROP TABLE #DepartmentCount;
	
	SELECT  DISTINCT
			DA.Name,
		    GovEmp.[MDName] AS [Department],
			(	 SELECT count(distinct vGovEmp.SAIDNumber)
				 FROM vSupplierDirectorFlag vGovEmp
				 INNER JOIN [MasterOwnership] mo on mo.MasterOwnershipID = vGovEmp.MasterOwnershipID 
				 WHERE (vGovEmp.MDGovernmentTypeID  = GovEmp.MDGovernmentTypeID)
				AND (vGovEmp.SAIDNumber = @EmpID or @EmpID IS NULL or @EmpID = '')
			    AND NOT (vGovEmp.SupplierClassificationID = 4 AND vGovEmp.SupplierSubClassificationID = 15)
				AND vGovEmp.SupplierClassificationID NOT IN (6,5) 
				) as EmployeeCount
   INTO #DepartmentCount  FROM vSupplierDirectorFlag GovEmp
	 INNER JOIN [MasterOwnership] mo on mo.MasterOwnershipID = GovEmp.MasterOwnershipID 
	 INNER JOIN [dbo].[LinkIndicator] BA ON [BA].[GovernmentTypeID] = [GovEmp].[GovernmentTypeID]
	 INNER JOIN [dbo].[MDSupplierSubClassification] DA WITH(NOLOCK) ON DA.[SupplierSubClassificationID] = BA.[SupplierSubClassificationID]
   WHERE  (GovEmp.MDGovernmentTypeID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
		 OR @OoSIds = null or @OoSIds = '')
   AND (GovEmp.SAIDNumber = @EmpID or @EmpID IS NULL or @EmpID = '')
   AND NOT (GovEmp.SupplierClassificationID = 4 AND GovEmp.SupplierSubClassificationID = 15)
   AND GovEmp.SupplierClassificationID NOT IN (6,5) 	
   
   SELECT DISTINCT (CASE WHEN (x.EmployeeCount IS NULL) THEN y.Name ELSE x.Name END) as [Name],
		   (CASE WHEN (x.EmployeeCount IS NULL) THEN y.OOSState ELSE x.Department END) as Department, 
		   (CASE WHEN (x.EmployeeCount IS NULL) THEN y.EmployeeCount ELSE x.EmployeeCount END) AS EmployeeCount 
		   FROM SELECTedOrganOfState y LEFT JOIN #DepartmentCount x 
		   ON 	y.OOSState = x.Department
		   WHERE  y.UserId = @LoggedUser
	
END
GO
