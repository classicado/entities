USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[KnowConcatSAGeography]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get To know the relationships between MasterData
-- =======================================================================

CREATE PROCEDURE [dbo].[KnowConcatSAGeography]

AS
BEGIN
	SET NOCOUNT ON;

Create table CountryToWard 
(CountryToWardID [int] IDENTITY(1,1) NOT NULL,
Country  varchar (max),
Province  varchar (max),
Municipality varchar (max),
City varchar (max),
Suburb varchar (max),
Ward varchar (max)
)

insert into CountryToWard (Country,Province,Municipality,City,Suburb,Ward)
select '{"ID": "'+ convert(varchar(10),mdc.CountryID) +'", "Name"" "'+ mdc.name + '", "Code": "' +convert(varchar(10),mdc.CountryID)+'", "Parent": '+ 'Null'+ '},' AS Country,
'{"ID": "'+ mdp.Code +'", "Name"" "'+ mdp.name + '", "Code": "' +mdp.Code+'", "Parent": '+ convert(varchar(10),mdc.CountryID)+ '},' AS Province,
'{"ID": "'+ mdm.Code +'", "Name"" "'+ mdm.name + '", "Code": "' +mdm.Code+'", "Parent": '+ mdp.Code+ '},' AS Municipality,
'{"ID": "'+ mdci.Code +'", "Name"" "'+ mdci.name + '", "Code": "' +mdci.Code+'", "Parent": '+ mdm.Code+ '},' AS City,
'{"ID": "'+ mds.Code +'", "Name"" "'+ mds.name + '", "Code": "' +mds.Code+'", "Parent": '+ mdci.Code+ '},' AS Suburb,
'{"ID": "'+ mdw.wardcode +'", "Name"" "'+ mdw.code + '", "Code": "' +mdw.wardcode+'", "Parent": '+ mds.Code+ '},' AS Ward
from [dbo].[MDCountry] mdc
inner join [dbo].[MDProvince] mdp
ON mdc.CountryID = mdp.CountryID
inner join MDDistrict mdis
on mdis.ProvinceID = mdp.ProvinceID
inner join [dbo].[MDMunicipality] mdm
on mdm.DistrictID = mdis.DistrictID
inner join [dbo].[MDCity] mdci
on mdci.MunicipalityID = mdm.MunicipalityID
inner join  [dbo].[MDSuburb]  mds
on mds.CityID = mdci.CityID
inner join dbo.MDWard mdw
on mds.SuburbID = mdw.SuburbID




--	select CountryToWardID,'1' as CO, country 
--	from CountryToWard
--union 
	select CountryToWardID,'2' as CO,Province AS country 
	from CountryToWard
Union 
	select CountryToWardID,'3' as CO,Municipality AS country
	from CountryToWard
union 
	select CountryToWardID,'4' as CO,City AS country
	from CountryToWard
Union 
	select CountryToWardID,'5' as CO,Suburb AS country
	from CountryToWard
union 
	select CountryToWardID,'6' as CO,Ward AS country
	from CountryToWard
	order by CountryToWardID,CO


drop table CountryToWard


END

GO
