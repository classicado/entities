USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOrganOfStateUserAndPrimaryUser]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vOrganOfStateUserAndPrimaryUser] AS
select 
  --top 100
  DISTINCT 
Email  as 'Username'
,concat(  Name,' ',Surname) as 'FullName'
, (select top 1  c.SAIDNumber from ContactDetails c   where c.UserID = v.UserID ) as SAIDNumber
--,Email
 ,UserID
,CreateDate
,LoginTime 





 ,[Organ of State Type]
,[SupplierType]
,[SupplierSubType]
 ,( select top 1 t.Name from MDGovernmentType t where t.GovernmentTypeID = v.GovernmentTypeID ) as 'GovernmentType'

,( 
select top 1 
 g.DepartmentName 
from ContactDetails c 
INNER JOIN GovernmentEmployeeVerification g on g.IdentificationNumber = c.SAIDNumber
 where c.UserID = v.UserID
) as 'Employment Department'



, concat( ( select top 1 o.Name from vOrganOfStateUser o where o.GovernmentTypeID = v.GovernmentTypeID and o.[OrganOfStateRole] = 'OoS Primary user')  
 , ' '
,( select top 1 o.Surname from vOrganOfStateUser o where o.GovernmentTypeID = v.GovernmentTypeID and o.[OrganOfStateRole] = 'OoS Primary user')  ) as 'Primary User FullName'
,( select top 1 o.Email from vOrganOfStateUser o where o.GovernmentTypeID = v.GovernmentTypeID and o.[OrganOfStateRole] = 'OoS Primary user') as 'Primary User Email'



from vOrganOfStateUser v with(nolock)

 
GO
