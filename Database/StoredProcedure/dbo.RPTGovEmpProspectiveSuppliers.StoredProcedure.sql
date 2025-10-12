USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGovEmpProspectiveSuppliers]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: <Create Date,,>
-- Description:	list of ProspectiveSuppliers
-- =============================================
CREATE PROCEDURE [dbo].[RPTGovEmpProspectiveSuppliers] 
@SuperUser varchar(10) 
,@FilterDetail varchar(600)

AS
BEGIN


	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

	declare		@MySuperUser varchar(10) = @SuperUser
	declare		@MyFilterDetail varchar(250) = @FilterDetail


IF @MyFilterDetail='All'
BEGIN 

SELECT DISTINCT 
		  A.[MasterSupplierIdentificationID]
		 ,d.Value [Government Employee]
		 ,c.Name+' '+c.Surname as  [Employee Name]
		 , c.SAIDNumber 
		 ,c.CellphoneNumber as [Employee Cellphone number]
		 ,c.Email as [Employee email]
		 ,a.SupplierNumber
		 ,g.LegalName
		 ,mged.Department 
		 --,GE.Designation
		 ,mc.Name +' '+mc.Surname as [Contact Name]
		 ,mc.CellphoneNumber
		 ,mc.EmailAddress
    FROM	[dbo].[MasterSupplierFlag] D 
		INNER JOIN [dbo].[MDSupplierFlag] F ON F.[SupplierFlagID] = D.[SupplierFlagTypeID]
                                                AND D.[SupplierFlagTypeID] = 1 -- Gov Employee
                                                AND D.[SubsetID] = 6  -- Members/Directors
												and d.Value=1
												AND F.[Name] = 'DPSA'
	INNER JOIN MasterGovEmployeeDepartment mged ON mged.MasterSupplierFlagID = D.MasterSupplierFlagID
    INNER JOIN [dbo].[LinkMasterSupplierOwnership] B ON B.MasterOwnershipID = d.MasterSubsetID
	INNER JOIN [dbo].[MasterSupplierIdentification] A ON A.MasterSupplierIdentificationID = B.MasterSupplierID
												AND A.[IsActive] = 1 
	INNER JOIN [dbo].[MasterSupplierDetail] G ON G.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
    INNER JOIN [dbo].[MasterOwnership] C ON C.[MasterOwnershipID] = B.[MasterOwnershipID]
										AND C.IDTypeID=1 -- SA ID Number
										AND C.IsActive = 1
	INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = C.[DirectorStatusID]
										AND E.[Name] <> 'Removed'
    INNER JOIN LinkMastersupplierContact lmsc on lmsc.MasterSupplierID = a.MasterSupplierIdentificationID
	INNER JOIN MasterContact mc on mc.MasterContactID = lmsc.MasterContactID and IsPreferred = 1 
	--LEFT JOIN  [dbo].[GovernmentEmployee] GE ON GE.IdentificationNumber = C.SAIDNumber
    ORDER BY mged.Department 


END ELSE 
IF @MySuperUser = 'Yes'
BEGIN 

SELECT DISTINCT
		  A.[MasterSupplierIdentificationID]
		 ,d.Value [Government Employee]
		 ,c.Name+' '+c.Surname as  [Employee Name]
		 , c.SAIDNumber 
		 ,c.CellphoneNumber as [Employee Cellphone number]
		 ,c.Email as [Employee email]
		 ,a.SupplierNumber
		 ,g.LegalName
		 ,mged.Department 
		 --,GE.Designation
		 ,mc.Name +' '+mc.Surname as [Contact Name]
		 ,mc.CellphoneNumber
		 ,mc.EmailAddress
    FROM
       [dbo].[MasterSupplierIdentification] A
	INNER JOIN [dbo].[MasterSupplierDetail] G ON G.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
    INNER JOIN [dbo].[LinkMasterSupplierOwnership] B ON B.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
    INNER JOIN [dbo].[MasterOwnership] C ON C.[MasterOwnershipID] = B.[MasterOwnershipID]
										AND C.IDTypeID=1 -- SA ID Number
										AND C.IsActive = 1
	INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = C.[DirectorStatusID]
										AND E.[Name] <> 'Removed'
    INNER JOIN [dbo].[MasterSupplierFlag] D ON D.[MasterSubsetID] = C.[MasterOwnershipID]
                                                AND D.[SupplierFlagTypeID] = 1 -- Gov Employee
                                                AND D.[SubsetID] = 6  -- Members/Directors
	INNER JOIN [dbo].[MDSupplierFlag] F ON F.[SupplierFlagID] = D.[SupplierFlagTypeID]
											AND F.[Name] = 'DPSA'
	INNER JOIN MasterGovEmployeeDepartment mged ON mged.MasterSupplierFlagID = D.MasterSupplierFlagID
	INNER JOIN LinkMastersupplierContact lmsc on lmsc.MasterSupplierID = a.MasterSupplierIdentificationID
	INNER JOIN MasterContact mc on mc.MasterContactID = lmsc.MasterContactID and IsPreferred = 1
	--LEFT JOIN  [dbo].[GovernmentEmployee] GE ON GE.IdentificationNumber = C.SAIDNumber
                                                 
     WHERE
        A.[IsActive] = 1 and d.Value=1
		AND mged.department = @MyFilterDetail

END ELSE 
BEGIN
SELECT DISTINCT
		  A.[MasterSupplierIdentificationID]
		 ,d.Value [Government Employee]
		 ,c.Name+' '+c.Surname as  [Employee Name]
		 , c.SAIDNumber 
		 ,c.CellphoneNumber as [Employee Cellphone number]
		 ,c.Email as [Employee email]
		 ,a.SupplierNumber
		 ,g.LegalName
		 ,mged.Department 
		 --,GE.Designation
		 ,mc.Name +' '+mc.Surname as [Contact Name]
		 ,mc.CellphoneNumber
		 ,mc.EmailAddress
    FROM
       [dbo].[MasterSupplierIdentification] A
	INNER JOIN [dbo].[MasterSupplierDetail] G ON G.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
    INNER JOIN [dbo].[LinkMasterSupplierOwnership] B ON B.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
    INNER JOIN [dbo].[MasterOwnership] C ON C.[MasterOwnershipID] = B.[MasterOwnershipID]
										AND C.IDTypeID=1 -- SA ID Number
										AND C.IsActive = 1
	INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = C.[DirectorStatusID]
										AND E.[Name] <> 'Removed'
    INNER JOIN [dbo].[MasterSupplierFlag] D ON D.[MasterSubsetID] = C.[MasterOwnershipID]
                                                AND D.[SupplierFlagTypeID] = 1 -- Gov Employee
                                                AND D.[SubsetID] = 6  -- Members/Directors
	INNER JOIN [dbo].[MDSupplierFlag] F ON F.[SupplierFlagID] = D.[SupplierFlagTypeID]
											AND F.[Name] = 'DPSA'
	INNER JOIN MasterGovEmployeeDepartment mged ON mged.MasterSupplierFlagID = D.MasterSupplierFlagID
	INNER JOIN LinkMastersupplierContact lmsc on lmsc.MasterSupplierID = a.MasterSupplierIdentificationID
	INNER JOIN MasterContact mc on mc.MasterContactID = lmsc.MasterContactID and IsPreferred = 1
	--LEFT JOIN  [dbo].[GovernmentEmployee] GE ON GE.IdentificationNumber = C.SAIDNumber
                                                 
     WHERE
        A.[IsActive] = 1 and d.Value=1
		AND mged.department = @MyFilterDetail

	END
END
GO
