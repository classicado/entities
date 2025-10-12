USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierOrdersGovernmentEmployeeDetail]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO













CREATE VIEW [dbo].[vSupplierOrdersGovernmentEmployeeDetail]
AS

SELECT [MasterSupplierOrderID]
      ,mo.[MasterSupplierIdentificationID]
      ,mo.[SupplierNumber]
      ,[OrderNumber]
      ,[OrderStatusID]
      ,[EnquiryName]
      ,[EnquiryTelephone]
      ,[DeliveryDecription]
      ,[DeliveryAddressStreet]
      ,[DeliveryAddressSuburb]
      ,[DeliveryAddressCity]
      ,[DeliveryAddressProvince]
      ,[DeliveryAddressCountry]
      ,[DeliveryAddressPostalCode]
      ,[OrderDate]
      ,[ExpectedDeliveryDate]
      ,[TotalOrderAmount]
      ,mo.[CreatedDate]
      ,[EditedDated]
      ,[SourceSystemID]
      ,[BusinessKey]
	  ,mdg.Name [Organ of State]
	  ,msd.LegalName [Supplier Legal Name]
	  ,msi.SupplierNumber + ' - ' + msd.LegalName [Supplier Number and Name]
	  ,isnull(b.[Government Employee],0) [Government Employee]
	  ,b.[Employee Name]
	  ,b.Department
	  ,b.Designation
	  ,b.[Employee Full Details]
	  ,case 
		when OOSTYPE.GovernmentTypeID is null then 'NOT Organ of State'
		else 'Organ of State'
		end [Organ of State Type]
  FROM [MasterSupplierOrders] mo
  left join MDGovernmentType mdg on mdg.GovernmentTypeID=mo.GovernmentTypeID
  left join MasterSupplierIdentification msi on msi.SupplierNumber=mo.SupplierNumber
  left join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
  left join 
	(
		select distinct * from 
		(
		SELECT DISTINCT
				A.[MasterSupplierIdentificationID]
				,d.Value [Government Employee]
				,c.Name+' '+c.Surname +'-'+c.SAIDNumber as  [Employee Name]
				,c.Name+' '+c.Surname+'-'+ c.SAIDNumber +' -'+c.CellphoneNumber +' -'+c.Email as  [Employee Full Details]
				,mged.Department
				,GE.Designation

			FROM
			   [dbo].[MasterSupplierIdentification] A
			INNER JOIN [dbo].[MasterSupplierDetail] G ON G.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
			INNER JOIN [dbo].[LinkMasterSupplierOwnership] B ON B.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
			INNER JOIN [dbo].[MasterOwnership] C ON C.[MasterOwnershipID] = B.[MasterOwnershipID]
												AND C.IDTypeID=1 -- SA ID Number
			INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = C.[DirectorStatusID]
												AND E.[Name] <> 'Removed'
			INNER JOIN [dbo].[MasterSupplierFlag] D ON D.[MasterSubsetID] = C.[MasterOwnershipID]
														AND D.[SupplierFlagTypeID] = 1 -- Gov Employee
														AND D.[SubsetID] = 6  -- Members/Directors
			INNER JOIN [dbo].[MDSupplierFlag] F ON F.[SupplierFlagID] = D.[SupplierFlagTypeID]
													AND F.[Name] = 'DPSA'
			INNER JOIN MasterGovEmployeeDepartment mged ON mged.MasterSupplierFlagID = D.MasterSupplierFlagID
			LEFT JOIN  [CentralSupplierDBUploads].[dbo].[GovernmentEmployee] GE ON GE.IdentificationNumber = C.SAIDNumber
                                                 
			WHERE
			A.[IsActive] = 1 and d.Value=1

		) a
	) b on b.MasterSupplierIdentificationID=mo.MasterSupplierIdentificationID
	outer apply 
	(
		select * from MasterSupplierDetail msd
		where msd.MasterSupplierIdentificationID=mo.MasterSupplierIdentificationID
		and (msd.SupplierClassificationID in (6,5))  
	)OOSTYPE






GO
