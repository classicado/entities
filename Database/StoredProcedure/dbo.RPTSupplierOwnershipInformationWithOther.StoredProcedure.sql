USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierOwnershipInformationWithOther]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
--exec [RPTSupplierOwnershipInformation]'MAAA0000107','DADDFEAA-2A4E-4203-8E83-C856EDF0A1C6'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierOwnershipInformationWithOther]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
BEGIN
SET NOCOUNT ON;
SET transaction isolation level read uncommitted;
--Declare @SupplierNumber varchar (11) = 'MAAA0000461'
-- Get Supplier Identification ID --
DECLARE @SupplierIdentificationID INT;
SELECT
@SupplierIdentificationID = [MasterSupplierIdentificationID]
FROM
[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
WHERE
[SupplierNumber] = @SupplierNumber;



select * from (

select mo.name +' '+mo.Surname  AS OwnerName
,CASE WHEN mo.IDTypeID =1 THEN mo.SAIDNumber
WHEN mo.IDTypeID =2 THEN mo.ForeignIDNUmber
WHEN mo.IDTypeID =3 THEN mo.ForeignPassportNumber
WHEN mo.IDTypeID =9 THEN mo.WorkPermitNumber
ELSE NULL END AS [Identification]
,CASE WHEN mo.IDTypeID =1 THEN 'Yes' ELSE 'No' END as SouthAfricanID
,CASE WHEN mo.IDTypeID =1 THEN mde.Name ELSE 'N/A' END AS Ethnic
,mdg.Name 
,mo.OwnershipPercentage
,Case when lmody.DemographicsID = 1 then 'Yes' else 'No' end as [Youth]
,Case when lmodd.DemographicsID = 2 then 'Yes' else 'No' end as [Disabled]
,Case when lmodmv.DemographicsID = 3 then 'Yes' else 'No' end as [MilitaryVeteran]
,msd.LegalName as Legal
,CASE WHEN mds.Rural = 0 THEN 'No' WHEN mds.Rural = null THEN '' WHEN mds.Rural = 1 THEN 'Yes' END AS RuralAddress
,CASE WHEN mds.Township = 0 THEN 'No' WHEN mds.rural = null THEN '' WHEN mds.Township = 1 THEN 'Yes' END AS TownshipAddress  
,CAST((SELECT STUFF((SELECT 
						',' + Y.[Name]
					 FROM [dbo].[MasterOwnershipDirectorType] Z
					 INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
					 WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
					 and z.DirectorTypeID not in (6,8)
					 GROUP BY Y.[Name]
					 ORDER BY Y.[Name]
				FOR XML PATH('')), 1, 1, '')) AS VARCHAR(500)) [DirectorType]
,msi.MasterSupplierIdentificationID
,msi.SupplierNumber
,msi.SupplierRegistrationSecurityNumber
from MasterOwnership mo 
INNER JOIN LinkMasterSupplierOwnership lmo on lmo.MasterOwnershipID =mo.MasterOwnershipID
inner join [MasterSupplierIdentification] msi
on msi.MasterSupplierIdentificationID = lmo.MasterSupplierID
inner join mastersupplierdetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
						
LEFT join MDSuburb mds on mds.SuburbID = mo.SuburbID
left join LinkMasterOwnershipDemographics lmody on lmody.MasterOwnershipID = mo.MasterOwnershipID and lmody.DemographicsID = 1
left join LinkMasterOwnershipDemographics lmodd on lmodd.MasterOwnershipID = mo.MasterOwnershipID  and lmodd.DemographicsID = 2
left join LinkMasterOwnershipDemographics lmodmv on lmodmv.MasterOwnershipID = mo.MasterOwnershipID  and lmodmv.DemographicsID = 3
left join [dbo].[MDEthnicGroup] mde on mde.EthnicGroupID = mo.EthnicGroupID
left join [dbo].[MDGender] mdg on mdg.GenderID = mo.GenderID
left join dbo.MDSupplierState s on s.SupplierStateID = msi.SupplierStateID
left join MDDirectorType t on t.DirectorTypeID = mo.DirectorTypeID
where msi.SupplierNumber = @SupplierNumber 
and mo.isowner = 1

and msi.SupplierRegistrationSecurityNumber =     @SupplierRegistrationSecurityNumber 
)A


union

select * from (
SELECT	
 mo.LegalName as OwnerName									 
,CASE WHEN msd.IDTypeID =1 THEN msd.SAIDNumber
WHEN msd.IDTypeID =2 THEN msd.ForeignIDNUmber
WHEN msd.IDTypeID =3 THEN msd.ForeignPassportNumber
WHEN msd.IDTypeID =9 THEN msd.WorkPermitNumber
ELSE NULL END AS [Identification]
, CASE MO.IDTypeID WHEN 1 THEN 'Yes' else 'No' END AS SouthAfricanID
,null Ethnic
, null name
, mo.SharesInterestPercentage as OwnershipPercentage
,null Youth
, null Disabled
,null MilitaryVeteran
, mo.LegalName
, null RuralAddress												
, null TownshipAddress
, null [DirectorType]
,c.MasterSupplierIdentificationID
,c.SupplierNumber
,c.SupplierRegistrationSecurityNumber



												
FROM    [dbo].[MasterOwnershipNonNatural]  mo  WITH (NOLOCK)
LEFT JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  B
ON  mo.MasterOwnershipNonNaturalID= B.MasterOwnershipNonNaturalID
left JOIN (SELECT LMO.MasterOwnershipNonNaturalID,
MSI.[MasterSupplierIdentificationID], MSI.SupplierNumber, msi.SupplierRegistrationSecurityNumber
FROM
[dbo].[MasterSupplierIdentification] MSI WITH (NOLOCK)
LEFT JOIN LinkMasterSupplierOwnershipNonNatural LMO ON 
LMO.MasterSupplierIdentificationID = MSI.MasterSupplierIdentificationID
LEFT JOIN MasterOwnershipNonNatural MO ON MO.MasterOwnershipNonNaturalID = LMO.MasterOwnershipNonNaturalID
AND LMO.MasterSupplierIdentificationID = MSI.MastersupplieridentificationID
where mo.IsActive = 1
						
)C ON  C.[MasterSupplierIdentificationID] = B.MasterSupplierIdentificationID
LEFT JOIN  [dbo].[ContactDetails] D  WITH (NOLOCK)
ON   D.UserID = mo.CreatedUserID
LEFT JOIN  [dbo].[ContactDetails] DD  WITH (NOLOCK)
ON   DD.UserID = mo.EditUserID
left join mastersupplierdetail msd on msd.MasterSupplierIdentificationID = c.MasterSupplierIdentificationID


)B
where b.SupplierNumber = @SupplierNumber 
and SupplierRegistrationSecurityNumber =     @SupplierRegistrationSecurityNumber

end
GO
