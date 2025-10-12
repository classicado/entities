USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOSupplierDirectorFlag]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO








-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of supplier director incl owner 
-- =============================================

CREATE VIEW [dbo].[vOCPOSupplierDirectorFlag]
AS
	
	select distinct
	msi.SupplierNumber
	,msi.MasterSupplierIdentificationID
	,msi.IsActive
	,msi.SupplierStateID
	,mo.MasterOwnershipID
	,mo.SAIDNumber
	,Flag.SupplierFlagID
	,Flag.[Description]
	,Flag.DateOfDeath
	,Flag.Department
	,Flag.Reason
	,Flag.LastValidationDate
 from MasterSupplierIdentification msi
inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
inner join LinkMasterSupplierOwnership lo on lo.MasterSupplierID=msi.MasterSupplierIdentificationID
inner join MasterOwnership mo on mo.MasterOwnershipID=lo.MasterOwnershipID
outer apply
(
	select top 99.999999 percent
		msf.LastValidationDate
		,dept.Department
		,fd.[Value] DateOfDeath
		,mdf.[Description]
		,mdf.SupplierFlagID
		,restr.Reason
		from MasterSupplierFlag msf 
	inner join MDSupplierFlag mdf on mdf.SupplierFlagID=msf.SupplierFlagTypeID
	left join MasterSupplierFlagDetail fd on fd.MasterSupplierFlagID=msf.MasterSupplierFlagID
	left join MasterGovEmployeeDepartment dept on dept.MasterSupplierFlagID=msf.MasterSupplierFlagID
	left join MDRestrictedSuppliers restr on restr.IdentificationNumber=mo.SAIDNumber and mdf.SupplierFlagID=2
	where msf.MasterSubsetID=mo.MasterOwnershipID
		and msf.SubsetID=6
		and msf.IsActive=1
		and msf.Value=1
	order by msf.LastValidationDate desc
)Flag
where 
	mo.IDTypeID=1
	and msi.IsActive=1
	and msi.SupplierStateID=1
	--order by Flag.Reason

GO
