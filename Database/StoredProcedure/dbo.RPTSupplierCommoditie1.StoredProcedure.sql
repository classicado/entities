USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierCommoditie1]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Commodities Data per supplier
--Usage:		EXEC [dbo].[RPTSupplierCommoditie1] 'MAAA0000006', 'CFAC82CD-A949-44F5-8C68-E58E0591BB9A'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierCommoditie1]
	@SupplierNumber varchar (11),
	@SupplierRegistrationSecurityNumber varchar(36)
AS
     BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;

			

;with detail as(SELECT  
	
	  --[MasterCommodityID], 
	  [Commodity Family] , SupplierNumber, Name, Description FROM (
		 
			SELECT 
			
	       -- [MasterCommodityID]
		  -- ,
		   [Commodity Family]
		   ,commodityfamilyid
		   , SupplierNumber
		   , Description
		   , Name

	


FROM     (select    	ROW_NUMBER() over (partition by  mx.FamilyName  order by mx.FamilyName desc ) as Rwrnk 
	       --, m.[MasterCommodityID]
		   , mx.FamilyName as [Commodity Family]
		   ,mx.CommodityFamilyID
		   , msi.SupplierNumber
		   , m.Description
		   , m.name 


		   from

            MasterSupplierIdentification msi INNER  JOIN 
                         LinkMasterSupplierCommodity  ON 
                         msi.MasterSupplierIdentificationID = LinkMasterSupplierCommodity.MasterSupplierIdentificationID INNER JOIN
                         MasterCommodity m ON  LinkMasterSupplierCommodity.MasterCommodityID = m.MasterCommodityID INNER JOIN
                         MasterCommodityGroup ON LinkMasterSupplierCommodity.MasterCommodityID = MasterCommodityGroup.MasterCommodityID INNER JOIN
                         MasterCommodityGroupItem MG ON MasterCommodityGroup.MasterCommodityGroupID = MG.MasterCommodityGroupID INNER JOIN
                         vFTSMDCommodityXML mx ON MG.CommodityID = mx.CommodityID
					WHERE
						msi.MasterSupplierIdentificationID = @SupplierIdentificationID
						AND SupplierNumber = @SupplierNumber)A  where Rwrnk = 1
				         	
					
		) b 
			    	 
					)

									
	--select * from detail





, commfam as (

select 
			 MasterCommodityId
			, [CommodityFamilyID]
			, [Commodity Family]
			, Name
			, Description
			, [Active]
			, [NationWide]
			, [ProvinceWide]
			, [CreatedUser]
			, CreatedDate
			, [EditUser]
			, [EditDate]
			
			from (
	SELECT 
			row_number() over (partition by  d.[Commodity Family] order by d.[Commodity Family] desc  ) as RwCnt
			,msi.SupplierNumber
			--,A.[CommodityFamilyID] as [NewCommodityFamilyID]
			, A.[MasterCommodityID]
			, d.[Name]
			, d.Description
			, f.[CommodityFamilyID]
			,d.[Commodity Family]
			,CASE WHEN A.[IsActive] = 1 THEN 'Active'
				  WHEN A.[IsActive] = 0 THEN 'Inactive'
			END [Active]
			,CASE WHEN A.[NationWide] = 1 THEN 'Yes'
				  WHEN A.[NationWide] = 0 THEN 'No'
			END [NationWide]
			,CASE WHEN A.[ProvinceWide] = 1 THEN 'Yes'
				  WHEN A.[ProvinceWide] = 0 THEN 'No'
			END [ProvinceWide]
			, cdc.[Email] as [CreatedUser]
			, cast(A.[CreatedDate] as varchar) as CreatedDate
			, cde.[Email] AS [EditUser]
			, cast(A.[EditDate] as varchar) as  [EditDate]
	      
		FROM
			[dbo].[MasterCommodity] A
		INNER  JOIN [dbo].[LinkMasterSupplierCommodity] B WITH (FORCESEEK)
		 ON B.[MasterCommodityID] = A.[MasterCommodityID]
		
	 
		INNER JOIN (SELECT
						[MasterSupplierIdentificationID], SupplierNumber
					FROM
						[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
					WHERE
						MasterSupplierIdentificationID = @SupplierIdentificationID
						AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
					) msi ON msi.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
					 inner join detail d on d.SupplierNumber = msi.SupplierNumber
					 and d.SupplierNumber = @SupplierNumber
		INNER JOIN [dbo].[ContactDetails] cdc WITH (NOLOCK) ON cdc.UserID = A.CreatedUserID
		INNER JOIN [dbo].[ContactDetails] cde WITH (NOLOCK) ON cde.UserID = A.EditUserID
		INNER   JOIN   [dbo].MasterCommodityGroup MCG 
		ON MCG.MasterCommodityID= a.MasterCommodityID		
		INNER JOIN   [dbo].[MDCommodityFamily] F  WITH (NOLOCK)
		ON F.SegmentID = MCG.SegmentID


		)Z where RwCnt = 1  and CommodityFamilyID is not null
		)
	--select distinct * from commfam option (recompile)

		, Nation_Wide  ([NationWide]) AS
(SELECT x FROM (VALUES ('Yes'), ('No')) f(x) ),
Province_Wide ([ProvinceWide]) AS
(SELECT x FROM (VALUES ('Yes'), ('No')) f(x) )



,location as (select * from (
		SELECT distinct   c.*
						, row_number() over (partition by c.[Commodity Family] order by c.[Commodity Family] ) as RWOrder
						,cast(CASE WHEN cast(c.[NationWide]  as nvarchar) = 'Yes' THEN  'NationWide'  else (CASE WHEN cast(pw.[ProvinceWide] as nvarchar)  = 'Yes' THEN   'ProvinceWide: ' + cast(vl.ProvinceName as nvarchar) + ' DISTRICT: ' + cast(vl.DistrictName as nvarchar)+  ' MUNICIPALITY:  ' +  cast(vl.MunicipalityName as nvarchar) ELSE '' END)
						END as nvarchar(max)) as Location
						FROM 
				       Nation_Wide nw left join  commfam c on nw.NationWide = c.NationWide
					   left join Province_Wide pw on pw.ProvinceWide = c.ProvinceWide 
					   left join MasterCommodityProvince mcp on mcp.MasterCommodityID = c.MasterCommodityID
					   left join vFTSMDLocalityXML vl on vl.ProvinceID = mcp.ProvinceID
					   ) x
					   where rwOrder = 1 and CommodityFamilyID is not null
					   )
		
				
--select distinct * from location option (recompile)
	
	, final as (	
				
select distinct *, row_number() over (partition by mastercommodityid order by [Commodity Family]) as [NewCommodityFamilyID] from location --where MasterCommodityID is not null
where RWOrder = 1 --and CommodityFamilyID is not null
)


, result AS(

				SELECT   
			   NewCommodityFamilyID,  TempPivot.Property, left(TempPivot.Value, (1000)) as Value
			 
			FROM   
			  (SELECT  
					   
						cast([Name] as  nvarchar(max)) as  [Name],
						cast([Description]as  nvarchar(max)) as  [Description],
						cast([Commodity Family] as  nvarchar(max)) as  [Commodity Family],
						cast(CreatedUser as  nvarchar(max)) as  [Created by],
						cast(CreatedDate as  nvarchar(max)) as  [Created date],
						cast(EditUser as  nvarchar(max)) as  [Edit by],
						cast(EditDate as  nvarchar(max)) as  [Edit date],
						cast([Location] as  nvarchar(max)) as   [Location],
						cast([NationWide] as  nvarchar(max)) as  [Nationwide],
						cast([ProvinceWide] as  nvarchar(max)) as  [Province wide],
						NewCommodityFamilyID

	from final		   ) Person
			  UNPIVOT (Value For Property In (	
			           	
						[Name],
						[Description],
						[Commodity family],
						[Created by] ,
						[Created date] ,
						[Edit by] ,
						[Edit date],
						[Location]
					
						)) AS TempPivot )
				
				
	--	select * from result		

	
	
	, CTE AS
		(
			   SELECT 
					  C,
					  ROW_NUMBER() OVER (PARTITION BY NewCommodityFamilyID, C ORDER BY SR ) AS R,
					  DENSE_RANK() OVER (ORDER BY NewCommodityFamilyID desc) AS B,
					  CAST(NewCommodityFamilyID AS NVARCHAR) AS NewCommodityFamilyID,
					  Property,
					   cast(VALUE AS nvarchar(MAX)) AS VALUE
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY SR ) AS C,
							 SR,
							 CAST(NewCommodityFamilyID AS NVARCHAR) AS NewCommodityFamilyID,
							 Property,
							  cast(VALUE AS nvarchar(MAX)) AS VALUE
					  FROM
							 (
								   SELECT 
										  ROW_NUMBER() OVER (PARTITION BY NewCommodityFamilyID ORDER BY (SELECT 0)) AS SR,
										  CAST(NewCommodityFamilyID AS NVARCHAR) AS NewCommodityFamilyID,
										  Property,
										 cast(VALUE AS nvarchar(MAX)) AS VALUE
								   FROM
										  result
							 ) AS A
			   ) AS B
		-- )  select * from cte


		), CTEWITHBLANKS AS (select * from(
		SELECT   
		
						CAST(CTE1.NewCommodityFamilyID AS NVARCHAR) AS R,
						CAST(CTE1.B AS NVARCHAR) AS B,
						CAST(CTE1.R AS NVARCHAR) AS NewCommodityFamilyID,
						cast(cte2.property as nvarchar) as Col1Property,
						cast(CTE2.Value AS nvarchar(MAX)) AS Col1Val,
						NULL AS Blank,
						CTE1.Property AS Col2Property,
						cast(CTE1.Value AS nvarchar(MAX)) AS Col2Val
			FROM        CTE AS CTE1  inner join cte cte2 on cte1.r = cte2.r and cte1.b = cte2.b 
)x
	
	 )
		
	
	, finals as (select
	dense_rank() over ( partition by Col1Property   order by newid()) as rwrnk,
	
	* from CTEWITHBLANKS   where Col1Property <> Col2Property and r <> NewCommodityFamilyID
		)

, FINALFINAL AS (


		select
	  rwrnk,  NewCommodityFamilyID,  Col1Property, Col1Val, Col2Property, Col2Val,  Blank

		from finals where Col1Property in ('Name','Description','Commodity Family','Created by')

union
			select
	  rwrnk,  null as NewCommodityFamilyID, null as Col1Property, null as Col1Val, null as Col2Property, null as Col2Val, Blank

		from finals where Col1Property in ('Name','Description','Commodity Family','Created by')
		)

		SELECT  coalesce(Col1Property, 'COMMODITY ' + CAST(rwrnk AS NVARCHAR)) as Col1Property, '' AS Ba, coalesce(Col1Val, '') as Col1Val,  Blank,
		coalesce(Col2Property,'' ) as Col2Property,    '' as Bi, coalesce(Col2Val, '') as Col2Val
		FROM FINALFINAL

		order by rwrnk, NewCommodityFamilyID
		option (recompile)
		end

GO
