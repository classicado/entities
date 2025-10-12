USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGovEmpStateSupplierEmployeeCount]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE PROCEDURE [dbo].[RPTGovEmpStateSupplierEmployeeCount]
	 @Id varchar(100)	 
	,@loggedUser INT = NULL 
	,@OoSIds varchar(max) 
	,@DateFrom datetime
	,@DateTo datetime
AS
BEGIN

	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;

 IF OBJECT_ID('tempdb..#DepartmentCount') IS NOT NULL
 DROP TABLE #DepartmentCount;


	SELECT  j.Name,
		    j.OOSState as Department,
		    SUM(EmployeeCount) as EmployeeCount
	INTO #DepartmentCount
	FROM 
	(
			SELECT DISTINCT 
				xs.Name,
				xs.OOSState,
				GovEmp.SAIDNumber,
			   (CASE WHEN GovEmp.SAIDNumber IS NULL THEN 0 ELSE 1 END) AS EmployeeCount
			FROM vSupplierDirectorFlag GovEmp
			INNER JOIN [MasterOwnership] mo on mo.MasterOwnershipID = GovEmp.MasterOwnershipID 
			INNER JOIN [dbo].[LinkIndicator] BA ON [BA].[GovernmentTypeID] = [GovEmp].[GovernmentTypeID]
			INNER JOIN [dbo].[MDSupplierSubClassification] DA WITH(NOLOCK) ON DA.[SupplierSubClassificationID] = BA.[SupplierSubClassificationID]  
			INNER JOIN [dbo].[LinkMasterSupplierOwnership] LB ON LB.MasterOwnershipID = mo.MasterOwnershipID
			INNER JOIN [dbo].[MasterSupplierIdentification] A ON A.MasterSupplierIdentificationID = LB.MasterSupplierID 
			INNER JOIN MasterSupplierOrders mso on mso.MasterSupplierIdentificationID =  A.MasterSupplierIdentificationID
			INNER JOIN LinkMastersupplierContact lmsc on lmsc.MasterSupplierID = a.MasterSupplierIdentificationID
			INNER JOIN MasterContact mc on mc.MasterContactID = lmsc.MasterContactID
			INNER JOIN MDGovernmentType mxx on mxx.GovernmentTypeID = GovEmp.GovernmentTypeID
			INNER JOIN SelectedOrganOfState xs on xs.OOSState = mxx.Name 
			AND NOT (GovEmp.SupplierClassificationID = 4 AND GovEmp.SupplierSubClassificationID = 15)
			AND GovEmp.SupplierClassificationID NOT IN (6,5) 
			AND (mso.OrderDate >= @DateFrom and mso.OrderDate <= @DateTo)
			WHERE  (GovEmp.MDGovernmentTypeID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
			OR @OoSIds = null or @OoSIds = '')
			AND (GovEmp.SAIDNumber = @Id or @Id IS NULL or @Id = '')
			AND xs.UserId = @loggedUser
			group by xs.Name, xs.OOSState, GovEmp.SAIDNumber
	) as  j 
	group by J.Name,
	j.OOSState	 


	SELECT DISTINCT (CASE WHEN (x.EmployeeCount IS NULL) THEN y.Name ELSE x.Name END) as [Name],
		   (CASE WHEN (x.EmployeeCount IS NULL) THEN y.OOSState ELSE x.Department END) as Department, 
		   (CASE WHEN (x.EmployeeCount IS NULL) THEN y.EmployeeCount ELSE x.EmployeeCount END) AS EmployeeCount 
		   FROM SelectedOrganOfState y LEFT JOIN #DepartmentCount x 
		   ON 	y.OOSState = x.Department
		   WHERE  y.UserId = @LoggedUser

END
GO
