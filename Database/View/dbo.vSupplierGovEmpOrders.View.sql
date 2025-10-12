USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierGovEmpOrders]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO





CREATE VIEW [dbo].[vSupplierGovEmpOrders]
AS

SELECT DISTINCT
        vGovEmp.SupplierNumber
		,vGovEmp.IsActive
		,vGovEmp.CreatedDate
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
		,vGovEmp.Province
		,vo.OrderNumber
		,vo.TotalOrderAmount
		,vo.OrderDate
		,vo.SupplierNumber [OrderSupplierNumber]
		,case 
			when OOSTYPE.GovernmentTypeID is null then 'NOT Organ of State'
			else 'Organ of State'
			end [Organ of State Type]

		,vo.[Organ of State] as 'OOS That Issued Order'
     FROM vSupplierDirectorFlag vGovEmp
	 left join vSupplierOrders vo on vo.SupplierNumber=vGovEmp.SupplierNumber
		outer apply 
		(
			select msd.GovernmentTypeID from MasterSupplierDetail msd
			inner join MasterSupplierIdentification si on si.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
			where si.SupplierNumber=vGovEmp.SupplierNumber
			and (msd.SupplierClassificationID in (6,5))  
		)OOSTYPE





GO
