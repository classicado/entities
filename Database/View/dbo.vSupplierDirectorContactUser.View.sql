USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierDirectorContactUser]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




CREATE VIEW [dbo].[vSupplierDirectorContactUser]
AS
	select distinct ---top 1000 
	msi.SupplierNumber
	,mo.SAIDNumber
	,mo.Name
	,mo.Surname
	,mo.CellphoneNumber
	,mo.Email
	,'Director' Subset
	,mo.MasterOwnershipID [SubsetPK]
	,mo.CreatedDate
	,mo.EditDate
from MasterSupplierIdentification msi
inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
inner join LinkMasterSupplierOwnership lo on lo.MasterSupplierID=msi.MasterSupplierIdentificationID
inner join MasterOwnership mo on mo.MasterOwnershipID=lo.MasterOwnershipID
where mo.Email not in
(
'csd.safetynetbatch@treasury.gov.za'
,'csd.reverifybatch@treasury.gov.za'
,'csd.cipcbatch@treasury.gov.za'
,'csd.reverifybatchmanual@treasury.gov.za'
,'csd.masterdata@treasury.gov.za'
,'csd.safetynetbatchupload@treasury.gov.za'
,'csd.safetynetbatchdownload@treasury.gov.za'
,'csd.safetynetbatchpriority@treasury.gov.za'
,'csd.dataconversion@treasury.gov.za'
)

union all

select distinct ---top 1000 
	msi.SupplierNumber
	,mc.SAIDNumber
	,mc.Name
	,mc.Surname
	,mc.CellphoneNumber
	,mc.EmailAddress Email
	,'Contact' Subset
	,mc.MasterContactID [SubsetPK]
	,mc.CreatedDate
	,mc.EditDate
from MasterSupplierIdentification msi
inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
inner join LinkMasterSupplierContact lc on lc.MasterSupplierID=msi.MasterSupplierIdentificationID
inner join MasterContact mc on mc.MasterContactID=lc.MasterContactID
where mc.EmailAddress not in
(
'csd.safetynetbatch@treasury.gov.za'
,'csd.reverifybatch@treasury.gov.za'
,'csd.cipcbatch@treasury.gov.za'
,'csd.reverifybatchmanual@treasury.gov.za'
,'csd.masterdata@treasury.gov.za'
,'csd.safetynetbatchupload@treasury.gov.za'
,'csd.safetynetbatchdownload@treasury.gov.za'
,'csd.safetynetbatchpriority@treasury.gov.za'
,'csd.dataconversion@treasury.gov.za'
)

union all

select distinct ---top 1000 
	msi.SupplierNumber
	,cd.SAIDNumber
	,cd.Name
	,cd.Surname
	,cd.CellphoneNumber
	,cd.Email
	,'User' Subset
	,cd.ContactDetailsID [SubsetPK]
	,cd.CreateDate CreatedDate
	,cd.EditDate
from ContactDetails cd 
left join LinkMasterSupplierUser lu on lu.UserID=cd.UserID
left join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=lu.MasterSupplierIdentificationID
left join MasterSupplierIdentification msi on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
where cd.Email not in
(
'csd.safetynetbatch@treasury.gov.za'
,'csd.reverifybatch@treasury.gov.za'
,'csd.cipcbatch@treasury.gov.za'
,'csd.reverifybatchmanual@treasury.gov.za'
,'csd.masterdata@treasury.gov.za'
,'csd.safetynetbatchupload@treasury.gov.za'
,'csd.safetynetbatchdownload@treasury.gov.za'
,'csd.safetynetbatchpriority@treasury.gov.za'
,'csd.dataconversion@treasury.gov.za'
)

GO
