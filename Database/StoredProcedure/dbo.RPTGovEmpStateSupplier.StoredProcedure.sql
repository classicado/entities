USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGovEmpStateSupplier]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE PROCEDURE [dbo].[RPTGovEmpStateSupplier]
	 @Id varchar(100)	 
	,@loggedUser INT = NULL 
	,@OoSIds varchar(max) 
	,@DateFrom datetime
	,@DateTo datetime

AS
BEGIN

	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;


	SELECT DISTINCT 
		  A.[MasterSupplierIdentificationID]
		 ,1 [Government Employee]
		 ,mo.Name+' '+mo.Surname as  [Employee Name]
		 ,mo.SAIDNumber 
		 ,mo.CellphoneNumber as [Employee Cellphone number]
		 ,mo.Email as [Employee email]
		 ,a.SupplierNumber
		 ,LegalName
		 ,GovEmp.Department 
		 --,GE.Designation
		 ,mc.Name +' '+mc.Surname as [Contact Name]
		 ,mc.CellphoneNumber
		 ,mc.EmailAddress
		 ,mso.OrderNumber
		 ,mso.OrderDate
		 ,mso.TotalOrderAmount
		 ,GovEmp.GovernmentTypeID
		 , STUFF(( select MC.EmailAddress + ','
			  from LinkMasterContactType lmc
			  inner join 
			  MasterContact MC on MC.MasterContactID = lmc.MasterContactID 
			  inner join 
			  LinkMasterSupplierContact L on L.MasterContactID = MC.MasterContactID
			  inner join 
			  MasterSupplierIdentification F on F.MasterSupplierIdentificationID = L.MasterSupplierID
			  inner join
			  [dbo].[MDContactType] TP on TP.ContactTypeID = lmc.ContactTypeID
			  where TP.EventCode = 'TYPE_BID_OFFICE' and F.SupplierNumber = mso.SupplierNumber
			  --order by MC.EmailAddress
			  FOR XML PATH(''),TYPE).value('(./text())[1]','VARCHAR(MAX)')
			  ,1,0,'') as SupplierEmail
			,
			 STUFF(( select MC.CellphoneNumber + ','
			  from LinkMasterContactType lmc
			  inner join 
			  MasterContact MC on MC.MasterContactID = lmc.MasterContactID 
			  inner join 
			  LinkMasterSupplierContact L on L.MasterContactID = MC.MasterContactID
			  inner join 
			  MasterSupplierIdentification F on F.MasterSupplierIdentificationID = L.MasterSupplierID
			  inner join
			  [dbo].[MDContactType] TP on TP.ContactTypeID = lmc.ContactTypeID
			  where TP.EventCode = 'TYPE_BID_OFFICE' and F.SupplierNumber = mso.SupplierNumber
			  --order by MC.EmailAddress
			  FOR XML PATH(''),TYPE).value('(./text())[1]','VARCHAR(MAX)')
			  ,1,0,'') as SupplierCellPhone
			,
			 STUFF(( select MC.[Name] +' '+ MC.Surname + ','
			  from LinkMasterContactType lmc
			  inner join 
			  MasterContact MC on MC.MasterContactID = lmc.MasterContactID 
			  inner join 
			  LinkMasterSupplierContact L on L.MasterContactID = MC.MasterContactID
			  inner join 
			  MasterSupplierIdentification F on F.MasterSupplierIdentificationID = L.MasterSupplierID
			  inner join
			  [dbo].[MDContactType] TP on TP.ContactTypeID = lmc.ContactTypeID
			  where TP.EventCode = 'TYPE_BID_OFFICE' and F.SupplierNumber = mso.SupplierNumber
			  --order by MC.EmailAddress
			  FOR XML PATH(''),TYPE).value('(./text())[1]','VARCHAR(MAX)')
			  ,1,0,'') as SupplierContactPerson
			  ,(select [Name] from MDGovernmentType where GovernmentTypeID = mso.GovernmentTypeID) as DepartmentFrom 
	 FROM vSupplierDirectorFlag GovEmp
	 INNER JOIN [MasterOwnership] mo on mo.MasterOwnershipID = GovEmp.MasterOwnershipID 
	 INNER JOIN [dbo].[LinkIndicator] BA ON [BA].[GovernmentTypeID] = [GovEmp].[GovernmentTypeID]
	 INNER JOIN [dbo].[MDSupplierSubClassification] DA WITH(NOLOCK) ON DA.[SupplierSubClassificationID] = BA.[SupplierSubClassificationID]  
	 INNER JOIN [dbo].[LinkMasterSupplierOwnership] LB ON LB.MasterOwnershipID = mo.MasterOwnershipID
	 INNER JOIN [dbo].[MasterSupplierIdentification] A ON A.MasterSupplierIdentificationID = LB.MasterSupplierID 
	 INNER JOIN MasterSupplierOrders mso on mso.MasterSupplierIdentificationID =  A.MasterSupplierIdentificationID
	 INNER JOIN LinkMastersupplierContact lmsc on lmsc.MasterSupplierID = a.MasterSupplierIdentificationID
	 INNER JOIN MasterContact mc on mc.MasterContactID = lmsc.MasterContactID and IsPreferred = 1 
	 INNER JOIN MDGovernmentType mxx on mxx.GovernmentTypeID = GovEmp.GovernmentTypeID
	 INNER JOIN SelectedOrganOfState xs on xs.OOSState = mxx.Name 
	 WHERE (GovEmp.SAIDNumber = @Id or @Id = '' or @Id IS NULL)
	 AND (GovEmp.GovernmentTypeID in (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds,','))
	 OR @OoSIds = null or @OoSIds = '')
	 AND NOT (GovEmp.SupplierClassificationID = 4 AND GovEmp.SupplierSubClassificationID = 15)
     AND GovEmp.SupplierClassificationID NOT IN (6,5) 
	 AND (convert(date,mso.OrderDate , 103) >= convert(date,@DateFrom , 103) 
	 AND convert(date,mso.OrderDate , 103) <= convert(date,@DateTo , 103))
	 AND xs.UserId = @loggedUser

 
END
GO
