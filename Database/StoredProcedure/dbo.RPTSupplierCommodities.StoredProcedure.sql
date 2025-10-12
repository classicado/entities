USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierCommodities]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Commodities Data per supplier
--Usage:		EXEC [dbo].[RPTSupplierCommodities] 'MAAA0000006', 'CFAC82CD-A949-44F5-8C68-E58E0591BB9A'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierCommodities]
	@SupplierNumber varchar (11),
	@SupplierRegistrationSecurityNumber varchar(36)
AS
    BEGIN

  	
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		------ Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT 
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
      SupplierNumber  = @SupplierNumber 
	 and SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber

 --	 declare @SupplierNumber varchar (11) = 'MAAA0000438', @SupplierRegistrationSecurityNumber varchar(36) = '15E83EC9-73E0-49CE-8879-B41CEF9A6381'
	----, @SupplierIdentificationID int = 2208 


	
	
	;
	
WITH Locations_CTE (ProvinceID, Prov, DistrictID, Distr, MunicipalityID,MasterCommodityID,Mun,SupplierNumber)  
AS   
(  
    select distinct mp.ProvinceID
		,mp.Name [Prov]
		,md.DistrictID
		,md.Name [Distr]
		,mm.MunicipalityID
		,mcl1.MasterCommodityID
		,mm.Name [Mun]
		,msi.SupplierNumber
	 from MasterSupplierIdentification msi
	inner join LinkMasterSupplierCommodity lc on lc.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
	inner join MasterCommodity mcc on mcc.MasterCommodityID=lc.MasterCommodityID
	inner join MasterCommodityLocation mcl1 on mcl1.MasterCommodityID =lc.MasterCommodityID
	inner join MDWard mw on mw.WardID=mcl1.WardID
	inner join MDSuburb ms on ms.SuburbID=mw.SuburbID
	inner join MDCity mc on mc.CityID=ms.CityID
	inner join MDMunicipality mm on mm.MunicipalityID=mc.MunicipalityID
	inner join MDDistrict md on md.DistrictID=mm.DistrictID
	inner join MDProvince mp on mp.ProvinceID=md.ProvinceID
	where msi.SupplierNumber=@SupplierNumber
),

commlabel as (
select distinct      

       msi.SupplierNumber

       ,mc.MasterCommodityID

       ,mc.Name

       ,mc.Description

       ,mc.CreatedDate 

	   ,mcg.SegmentID

       ,(SELECT cd.Email FROM ContactDetails cd where cd.UserID=mc.CreatedUserID)  as [Created by]

       ,mc.EditDate

       ,(SELECT cd.Email FROM ContactDetails cd where cd.UserID=mc.EditUserID) [Edit by]

       ,mdf.Name [Commodity Family]

        ,CASE 
              WHEN mc.ProvinceWide = 1 THEN 
              (SELECT 'Province wide: ' + SUBSTRING((
														select 
														'; ' + p.Name AS [text()] 
														from MDProvince p
														inner join MasterCommodityProvince mcp on mcp.ProvinceID=p.ProvinceID
														where 
																mcp.MasterCommodityID=mc.MasterCommodityID
																					FOR XML PATH(''))
																					, 3, 8000)
																					) 
              WHEN mc.NationWide = 1 THEN 'NationWide'
              ELSE 
                     (
                           SELECT SUBSTRING((
							select distinct  + char (10)  + char (10) + 'PROVINCE: ' + c1.Prov +   ' DISTRICT: ' + c1.Distr +   ' MUNICIPALITY: ' +
															  (SELECT SUBSTRING((select distinct '; ' + c.Mun AS [text()] 
																						from Locations_CTE c
																						where c.MasterCommodityID=c1.MasterCommodityID
																						and c.ProvinceID=c1.ProvinceID
																						and c.DistrictID=c1.DistrictID
																						FOR XML PATH(''))
																						, 3, 8000)
																						) -- to force new line in report
													   from Locations_CTE c1 
													   where c1.MasterCommodityID=mc.MasterCommodityID
													   FOR XML PATH(''))
																						, 3, 8000)
                     )
              END [Location]
			
																									

from MasterSupplierIdentification msi

inner join LinkMasterSupplierCommodity lc on lc.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID

inner join MasterCommodity mc on mc.MasterCommodityID=lc.MasterCommodityID

inner join MasterCommodityGroup mcg on mcg.MasterCommodityID=mc.MasterCommodityID

inner join MasterCommodityGroupItem mcgi on mcgi.MasterCommodityGroupID=mcg.MasterCommodityGroupID

inner join MDCommodity mdc on mdc.CommodityID=mcgi.CommodityID

inner join MDCommodityClass mdcl on mdcl.CommodityClassID=mdc.ClassID

inner join MDCommodityFamily mdf on mdf.CommodityFamilyID=mdcl.FamilyID

where msi.SupplierNumber=@SupplierNumber
	--mc.MasterCommodityID=1500
	--msi.SupplierNumber=@SupplierNumber and  msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber

       and mc.IsActive=1

	   )

	 ,final as ( 
	   select  ROW_NUMBER() over ( order by SegmentID)as CommLabel, * from commlabel inner join 
	   (select  * from(
	   select ROW_NUMBER() over ( order by SegmentID)as newLabelNR2 from commlabel)x)y on y.newLabelNR2 = newLabelNR2
	   and newLabelNR2 = 1
	   )

	  select * from final 

		order by commlabel

	   option (recompile)
	  

    END
GO
