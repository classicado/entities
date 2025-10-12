USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierCommoditiesLocation1]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe
-- Create date: 
-- Description:	Get Commodities Data per supplier
--Usage:		EXEC [dbo].[RPTSupplierCommodities] 'MAAA0000006'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierCommoditiesLocation1]
	@SupplierNumber varchar (11)

AS
    BEGIN

  	
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
--declare @SupplierNumber varchar (11) = 'MAAA0000471'
--		------ Get Supplier Identification ID --
				DECLARE @SupplierIdentificationID INT 
        
				SELECT
				@SupplierIdentificationID = [MasterSupplierIdentificationID]
				FROM
				[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
				WHERE
				SupplierNumber  = @SupplierNumber 
 
 
 
 ;WITH CNT AS  (

select   
  
  X.*
, a.*  

from (
SELECT distinct 
	  mc.name
	, mc.Description
	, s.Name Segment
	, s.code as SegmentCode
	, f.name as Family
	, f.code as FamilyCode
	, mdcc.Name Class
	, mdcc.code as ClassCode
	, mdc.Name Commodity
	, mdc.code as CommodityCode		
	, msi.MasterSupplierIdentificationID as MID
	, mc.MasterCommodityID as CID
	, mc.EditDate
	, ma.EditUserID
	, ma.CreatedDate
	, ma.CreatedUserID
			FROM MasterCommodity mc WITH (NOLOCK)
			INNER JOIN LinkMasterSupplierCommodity lmsc WITH (NOLOCK) ON lmsc.MasterCommodityID = mc.MasterCommodityID
			INNER JOIN MasterSupplierIdentification msi WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = lmsc.MasterSupplierIdentificationID
			INNER JOIN MasterSupplierDetail msd WITH (NOLOCK) ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			INNER JOIN MasterCommodityGroup mcg WITH (NOLOCK) ON mcg.MasterCommodityID = mc.MasterCommodityID
			LEFT JOIN MasterCommodityGroupItem mcgi WITH (NOLOCK) ON mcgi.MasterCommodityGroupID = mcg.MasterCommodityGroupID
			LEFT JOIN MasterCommodityLocation mcl WITH (NOLOCK) ON mcl.MasterCommodityID = mc.MasterCommodityID
			--INNER JOIN MasterCommodityProvince mcp WITH (NOLOCK) ON mcp.MasterCommodityID = mc.MasterCommodityID
			LEFT JOIN LinkMasterSupplierAddress la WITH (NOLOCK) ON la.MasterSupplierID = msi.MasterSupplierIdentificationID
			LEFT JOIN MasterAddress ma WITH (NOLOCK) ON ma.MasterAddressID = la.MasterAddressID
			left JOIN MDCommodity mdc WITH (NOLOCK) ON mdc.CommodityID = mcgi.CommodityID
			LEFT JOIN MDCommoditySegment s WITH (NOLOCK) ON s.CommoditySegmentID = mcg.SegmentID
			LEFT JOIN MDMunicipality m WITH (NOLOCK) ON m.MunicipalityID = ma.MunicipalityID
			LEFT JOIN MDCommodityClass mdcc WITH (NOLOCK) ON mdcc.CommodityClassID = mdc.ClassID
			inner join MDCommodityFamily f on f.CommodityFamilyID = mdcc.FamilyID
			WHERE msi.SupplierNumber = @SupplierNumber 

) a
outer apply (

SELECT  b.MasterSupplierIdentificationID

, CASE WHEN a.[NationWide]= 1 THEN 'true' 
       WHEN a.[NationWide]= 0 THEN 'false' END as NationWide 
, CASE WHEN a.[ProvinceWide]= 1 THEN 'true' 
       WHEN a.[ProvinceWide]= 0 THEN 'false' END as [ProvinceWide] 

					


,   case when(CASE WHEN a.[NationWide]= 1 THEN 'true' 
       WHEN a.[NationWide]= 0 THEN 'false' END) = 'true'  then 'NationWide' 
	   when ( CASE WHEN a.[ProvinceWide]= 1 THEN 'true' 
	   WHEN a.[ProvinceWide]= 0 THEN 'false' end )  = 'true' then 'ProvinceWide' end as NationalLocation
	,
'PROVINCE: ' + SupplierCommodityLocation.[ProvinceName]    
 +   ' DISTRICT: ' +  SupplierCommodityLocation.[DistrictName]  
 +   ' MUNICIPALITY: ' + SupplierCommodityLocation.[MunicipalityName] 
 + ' CITY: ' + SupplierCommodityLocation.[CityName]   
 + ' SUBURB: ' + SupplierCommodityLocation.[SuburbName] 
   as FullLocalityName  
, CASE WHEN a.[IsActive]= 1 THEN 'true'  WHEN a.[IsActive]= 0 THEN 'false' END AS [IsActive], 
a.MasterCommodityID	mastercommid							   
FROM dbo.[MasterCommodity] A WITH (NOLOCK)
left JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.MasterCommodityID = a.MasterCommodityID 
left JOIN dbo.[MasterCommodityLocation] D WITH (NOLOCK) ON D.[MasterCommodityID] = A.[MasterCommodityID]
left JOIN vFTSMDLocalityXML SupplierCommodityLocation WITH (NOLOCK) ON SupplierCommodityLocation.[WardID] = D.[WardID]
WHERE  A.[MasterCommodityID] = a.[MasterCommodityID]  
and b.MasterSupplierIdentificationID = @SupplierIdentificationID 

) x 
    where  x.mastercommid = a.CID 
	
	) select  * from cnt
                               
                         outer apply
                         (
                                 select 

								  	 (SELECT distinct SUBSTRING((
						select distinct
						SupplierCommodityProvince.[Name]  + ';' + char(10) AS [text()] 
						FROM  dbo.[MDProvince] SupplierCommodityProvince WITH (NOLOCK)
                                  INNER JOIN dbo.[MasterCommodityProvince] mcp WITH (NOLOCK) ON mcp.[ProvinceID] = SupplierCommodityProvince.[ProvinceID]
                                  INNER JOIN dbo.[MasterCommodity] mc WITH (NOLOCK) ON mc.[MasterCommodityID] = cnt.mastercommid
                                                                                                                           AND mc.[MasterCommodityID] = mcp.[MasterCommodityID]
                                                                                                                           AND mc.[ProvinceWide] = 1 
																			
																										
						FOR XML PATH(''))
						, 1, 8000)
						) Provinces
										
                               
                                  ) ProvinceNames

								   

	order by	  (Select top 1 max(editdate) from requestcommodity), editdate desc 
	
	
	END



GO
