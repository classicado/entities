USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierGovernmentEmployeeDirOrderDPSASpecific]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier director GovEmp flag
-- =============================================

CREATE VIEW [dbo].[vSupplierGovernmentEmployeeDirOrderDPSASpecific]
AS


select  distinct
	vd.SupplierNumber [CSD Supplier number]
	,vd.LegalName as [Supplier name]
	,FORMAT(vd.CreatedDate, 'yyyyMMdd') as [Supplier registration date]
	,case 
		when vd.IsActive = 1 then 'Active'
		else 'Inactive'
		end [Supplier status]
	,FORMAT(vd.EditDate, 'yyyyMMdd') as [Supplier status date]
	,vd.SupplierInactiveReason [Status reason]
	,vd.Tradingname [Trading name]
	,vd.Surname [Director Surname]
	,vd.Name [Director Name]
	,vd.SAIDNumber [Director SA ID number]
	,case 
		when vd.[DirectorIsActive] = 1 then 'Active'
		else 'Inactive'
		end [Director status]
	,FORMAT(vd.[DirectorEditDate], 'yyyyMMdd') as [Director status date]
	,Department [Organ of state name]
	--,g.Name [DepartmentOrderName]
		,case 
		when vd.[SupplierClassificationID] = 5 
			or vd.[SupplierClassificationID] = 6
			or vd.[SupplierSubClassificationID]=15 then 'Is OoS Type'
		else 'Is NOT OoS Type'
		end [OoSType]
	,vd.MasterOwnershipID
from vSupplierDirectorFlag vd
	left join MasterSupplierOrders mo on mo.SupplierNumber=vd.SupplierNumber
	left join MDGovernmentType g on g.GovernmentTypeID=mo.GovernmentTypeID
	--order by g.Name desc
--	union
--select --top 100 
--	vd.SupplierNumber 
--	,vd.LegalName
--	,vd.Tradingname
--	,vd.[SupplierClassification]
--	,vd.[SupplierClassificationID]
--	,vd.[SupplierSubClassification]
--	,vd.[SupplierSubClassificationID]
--	,vd.[GovernmentType]
--	,vd.[GovernmentTypeID]
--	,vd.LegalName [Name/LegalName]
--	,vd.SAIDNumber
--	,LastValidationDate
--	,Department
--		,case 
--		when Department like '%Gauteng%' then 'Province: Gauteng'
--		when Department like '%Northern Cape%' then 'Province: Northern Cape'
--		when Department like '%Eastern Cape%' then 'Province: Eastern Cape'
--		when Department like '%Western Cape%' then 'Province: Western Cape'
--		when Department like '%Natal%' then 'Province: Kwazulu Natal'
--		when Department like '%Free State%' then 'Province: Free State'
--		when Department like '%Limpopo%' then 'Province: Limpopo'
--		when Department like '%North West%' then 'Province: North West'
--		when Department like '%Mpumalanga%' then 'Province: Mpumalanga'
--		when Department like '%National:%' then 'National'
--		when Department like '%City of Tshwane Metropolitan Municipality%' then 'Province: Gauteng'
--		when Department like '%Mbombela - MP Local Municipality%' then 'Province: Mpumalanga'
--		when Department like '%Ekurhuleni Metropolitan Municipality%' then 'Province: Gauteng'
--		when Department like '%Ethekwini Metropolitan Municipality%' then 'Province: Kwazulu Natal'
--		when Department like '%Maluti-A-Phofung - FS Local Municipality%' then 'Province: Free State'
--		when Department like '%Molemole - LP Local Municipality%' then 'Province: Limpopo'
--		when Department like '%Maluti-A-Phofung - FS Local Municipality%' then 'Province: Free State'
--		when Department like '%Xhariep - FS District Municipality%' then 'Province: Free State'
--		when Department like '%Tswelopele - FS Local Municipality%' then 'Province: Free State'
--		else 'z' --'National Departments'
--		end Province
--	,mo.OrderNumber
--	,mo.TotalOrderAmount
--	,g.Name [DepartmentOrderName]
--		,case 
--		when vd.[SupplierClassificationID] = 5 
--			or vd.[SupplierClassificationID] = 6
--			or vd.[SupplierSubClassificationID]=15 then 'Is OoS Type'
--		else 'Is NOT OoS Type'
--		end [OoSType]
--		,vd.MasterSupplierIdentificationID [DirSIID]
--		,'SupplierIdentification' [CSDSubset]
--from vSupplierSIFlag vd
--	left join MasterSupplierOrders mo on mo.SupplierNumber=vd.SupplierNumber
--	left join MDGovernmentType g on g.GovernmentTypeID=mo.GovernmentTypeID














GO
