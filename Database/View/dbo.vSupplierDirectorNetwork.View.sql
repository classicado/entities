USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierDirectorNetwork]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


create VIEW [dbo].[vSupplierDirectorNetwork]
AS

select distinct
	msi.SupplierNumber
	,msi.MasterSupplierIdentificationID
	,msd.LegalName
	,mo.Name
	,mo.Surname
	,mo.CellphoneNumber
	,mo.Email
	,mo.SAIDNumber
	,Recur.Count
FROM MasterSupplierIdentification MSI
inner join mastersupplierdetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
INNER JOIN LinkMasterSupplierOwnership LO ON LO.MasterSupplierID=MSI.MasterSupplierIdentificationID
INNER JOIN MasterOwnership MO ON MO.MasterOwnershipID=LO.MasterOwnershipID
outer apply
(
	SELECT 
		MO1.SAIDNumber
		,COUNT(*) [Count]
	FROM MasterSupplierIdentification MSI1
	INNER JOIN LinkMasterSupplierOwnership LO1 ON LO1.MasterSupplierID=MSI1.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership MO1 ON MO1.MasterOwnershipID=LO1.MasterOwnershipID
	WHERE MO1.IDTypeID=1
		and mo1.SAIDNumber=mo.SAIDNumber
		and mo.SAIDNumber is not null
		and mo.SAIDNumber <> ''
	GROUP BY MO1.SAIDNumber
	--order by mo1.SAIDNumber
)Recur


GO
