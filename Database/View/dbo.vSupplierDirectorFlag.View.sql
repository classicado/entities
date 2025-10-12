USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierDirectorFlag]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier director GovEmp flag
-- =============================================

CREATE VIEW [dbo].[vSupplierDirectorFlag]
AS


SELECT DISTINCT
        A.SupplierNumber
		,a.IsActive
		,a.CreatedDate
		,a.EditDate
		,a.SupplierInactiveReason
		,b.LegalName
		,b.TradingName
		,sc.Name [SupplierClassification]
		,sc.SupplierClassificationID
		,ssc.Name [SupplierSubClassification]
		,ssc.SupplierSubClassificationID
		,mdg.Name [GovernmentType]
		,mdg.GovernmentTypeID
		,D.MasterOwnershipID
		,F.Value [FlagValue]
		,G.Name [FlagName]
		,convert(date,F.LastValidationDate) [LastValidationDate]
		,h.Department
		,d.Name
		,d.Surname
		,d.SAIDNumber
		,d.IsActive [DirectorIsActive]
		,d.EditDate [DirectorEditDate]
		,Provinces.Province
		,Provinces.District
		,case 
			when OOSTYPE.GovernmentTypeID is null then 'NOT Organ of State'
			else 'Organ of State'
			end [Organ of State Type]
		,case 
			when h.Department like 'National:%' then 'National Departments'
			when h.Department like 'Eastern Cape:%' 
				OR h.Department like 'Free State:%' 
				OR h.Department like 'Gauteng:%' 
				OR h.Department like 'KwaZulu-Natal:%' 
				OR h.Department like 'Limpopo:%' 
				OR h.Department like 'Mpumalanga:%' 
				OR h.Department like 'North West:%' 
				OR h.Department like 'Northern Cape:%' 
				OR h.Department like 'Western Cape:%' 
				then 'Provincial Departments'
			when h.Department like '%Metropol%' or h.Department like 'City of Johannesburg Municipality' then 'Metropolitan'
			when h.Department like '%EC%Municipal%'		then 'Municipal - Eastern Cape '
				when h.Department like '%LP%Municipal%'	then 'Municipal - Limpopo'
				when h.Department like '%KZ%Municipal%'	then 'Municipal - KwaZulu Natal'
				when h.Department like '%NW%Municipal%' then 'Municipal - North West'
				when h.Department like '%MP%Municipal%'	then 'Municipal - Mpumalanga'
				when h.Department like '%GP%Municipal%'	then 'Municipal - Gauteng'
				when h.Department like '%WC%Municipal%'	then 'Municipal - Westen Cape'
				when h.Department like '%FS%Municipal%' then 'Municipal - Free State'
				when h.Department like '%NC%Municipal%'	then 'Municipal - Northern Cape'
			--when h.Department like '%Municipal%' then 'Municipal'
			else 'SOE'
			end  [Employer Type]
			,case 
			when h.Department like 'National:%' then 'National Departments'
			when h.Department like 'Eastern Cape:%'		then 'Provincial - Eastern Cape'
			when h.Department like 'Free State:%'		then 'Provincial - Free State'
			when h.Department like 'Gauteng:%' 		then 'Provincial - Gauteng'
			when h.Department like 'KwaZulu-Natal:%' 	then 'Provincial - KwaZulu-Natal'
			when h.Department like 'Limpopo:%' 		then 'Provincial - Limpopo'
			when h.Department like 'Mpumalanga:%' 	then 'Provincial - Mpumalanga'
			when h.Department like 'North West:%' 	then 'Provincial - North West'
			when h.Department like 'Northern Cape:%' 	then 'Provincial - Northern Cape'
			when h.Department like 'Western Cape:%' 	then 'Provincial - Western Cape'
			when h.Department like '%Metropol%' or h.Department like 'City of Johannesburg Municipality' then 'Metropolitan'
			when h.Department like '%Municipal%' then 'Municipal'
			else 'SOE'
			end  [Employer Type Alternative],
			mdg.Name as MDName,
			mdg.GovernmentTypeID as MDGovernmentTypeID
     FROM
        [dbo].[MasterSupplierIdentification] A
	 INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
     INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
     INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
											AND D.[IDTypeID] = 1
	 INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
											AND E.[Name] <> 'Removed'
     INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
                                                 AND F.[SubsetID] = 6 -- Members/Directors
	 INNER JOIN dbo.MDSupplierFlag G on g.SupplierFlagID=f.SupplierFlagTypeID
	 inner join MasterGovEmployeeDepartment H on h.MasterSupplierFlagID=f.MasterSupplierFlagID
	 inner join MDSupplierClassification sc on sc.SupplierClassificationID=b.SupplierClassificationID
	 inner join MDSupplierSubClassification ssc on ssc.SupplierSubClassificationID=b.SupplierSubClassificationID
	 inner join MDGovernmentType mdg on mdg.Name=H.Department
	 outer apply
	 (
		select top 1 mdp.Name[Province]
			,mdd.Name [District]
		 from LinkMasterSupplierAddress la
		inner join MasterAddress ma on ma.MasterAddressID=la.MasterAddressID
		inner join MDProvince mdp on mdp.ProvinceID=ma.ProvinceID
		inner join MDDistrict mdd on mdd.DistrictID=ma.DistrictID
		where la.MasterSupplierID=a.MasterSupplierIdentificationID
			and ma.IsPreferred=1
	 )Provinces
	 outer apply 
		(
			select msd.GovernmentTypeID from MasterSupplierDetail msd
			inner join MasterSupplierIdentification si on si.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
			where si.MasterSupplierIdentificationID=a.MasterSupplierIdentificationID
			and 
			(
				(msd.SupplierClassificationID in (6,5))  
				or msd.SupplierSubClassificationID in (15)
			)
		)OOSTYPE
     WHERE        
		A.[IsActive] = 1
		AND A.[SupplierNumber] IS NOT NULL
		and F.IsActive=1
		and F.Value=1
	UNION
	select   msi.SupplierNumber ---This select from DPSA employee table
		,msi.IsActive
		,msi.CreatedDate
		,msi.EditDate
		,msi.SupplierInactiveReason
		,b.LegalName
		,b.TradingName
		,sc.Name [SupplierClassification]
		,sc.SupplierClassificationID
		,ssc.Name [SupplierSubClassification]
		,ssc.SupplierSubClassificationID
		,t.Name [GovernmentType]
		,t.GovernmentTypeID
		,mo.MasterOwnershipID
		,F.Value [FlagValue]
		,gg.Name [FlagName]
		,convert(date,F.LastValidationDate) [LastValidationDate]
		,d.DepartmentName COLLATE Latin1_General_CI_AS
		,mo.Name
		,mo.Surname
		,mo.SAIDNumber
		,mo.IsActive [DirectorIsActive]
		,mo.EditDate [DirectorEditDate]
		,Provinces.Province
		,Provinces.District
		,'' as [Organ of State Type]
		,'' as [Employer Type]
		,'' as [Employer Type Alternative],
			t.Name as MDName,
			t.GovernmentTypeID as MDGovernmentTypeID
			--mt.Name as DirectorType,
		--mo.OwnershipPercentage,
		--mo.MasterOwnershipID


from GovernmentEmployeeVerification g
inner join [CentralSupplierDBUploads].[dbo].[GovernmentEmployeeDPSADepartment] d on d.DepartmentName COLLATE Latin1_General_CI_AS = g.DepartmentName COLLATE Latin1_General_CI_AS
inner join MDGovernmentType t on d.DepartmentCode COLLATE Latin1_General_CI_AS = t.DPSAdepartmentCode COLLATE Latin1_General_CI_AS
inner join MasterOwnership mo on mo.SAIDNumber = g.IdentificationNumber AND mo.[IDTypeID] = 1
inner join [LinkMasterSupplierOwnership] c on c.MasterOwnershipID = mo.MasterOwnershipID
inner join [MasterSupplierIdentification] msi on msi.MasterSupplierIdentificationID = c.MasterSupplierID
INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = mo.[DirectorStatusID]
											AND E.[Name] <> 'Removed'
INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = mo.[MasterOwnershipID]
AND F.[SubsetID] = 6 -- Members/Directors
inner join MasterGovEmployeeDepartment H on h.MasterSupplierFlagID=f.MasterSupplierFlagID
INNER JOIN dbo.MDSupplierFlag gg on gg.SupplierFlagID=f.SupplierFlagTypeID
	 inner join MDSupplierClassification sc on sc.SupplierClassificationID=b.SupplierClassificationID
	 inner join MDSupplierSubClassification ssc on ssc.SupplierSubClassificationID=b.SupplierSubClassificationID

	-- 	 INNER JOIN [MasterOwnershipDirectorType] modt on mo.MasterOwnershipID = modt.MasterOwnershipID
	-- INNER JOIN [MDDirectorType] mt on mt.DirectorTypeID = modt.DirectorTypeID

	 outer apply
	 (
		select top 1 mdp.Name[Province]
			,mdd.Name [District]
		 from LinkMasterSupplierAddress la
		inner join MasterAddress ma on ma.MasterAddressID=la.MasterAddressID
		inner join MDProvince mdp on mdp.ProvinceID=ma.ProvinceID
		inner join MDDistrict mdd on mdd.DistrictID=ma.DistrictID
		where la.MasterSupplierID=msi.MasterSupplierIdentificationID
			and ma.IsPreferred=1
	 )Provinces
	 outer apply 
		(
			select msd.GovernmentTypeID from MasterSupplierDetail msd
			inner join MasterSupplierIdentification si on si.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
			where si.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
			and 
			(
				(msd.SupplierClassificationID in (6,5))  
				or msd.SupplierSubClassificationID in (15)
			)
		)OOSTYPE
     WHERE
		msi.[IsActive] = 1
		AND msi.[SupplierNumber] IS NOT NULL
GO
