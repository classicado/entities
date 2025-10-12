USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditOwnershipStatus]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTAuditOwnershipStatus]


@SupplierNumber varchar (11)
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
            [SupplierNumber] = @SupplierNumber

--declare @SupplierNumber varchar(12) = 'MAAA0000467'

;with cte as (
 

SELECT     
				
					 
					
					CASE WHEN ro.[IsRegistered] = 0 THEN 'Inactive' 
						 WHEN  ro.[IsRegistered] = '' THEN NULL  
						 WHEN  ro.[IsRegistered] = 1 THEN 'Active' END AS [IsRegistered]
				    ,CAST((
					SELECT STUFF((
					SELECT 
						',' + Y.[Name]
					 FROM [dbo].[RequestOwnershipDirectorType] Z
					 left JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
				WHERE Z.RequestOwnershipID = ro.RequestOwnershipID
					 and z.DirectorTypeID not in (8,12,25)
					 GROUP BY Y.[Name]
					 ORDER BY Y.[Name]
				FOR XML PATH('')), 1, 1, '')) AS VARCHAR(500)) [DirectorType]
				
				   ,mdit.Name AS [IDType]
				   ,mdds.Name AS [DirectorStatus]
				   	,  CASE WHEN ro.[Name] = '' 
						THEN NULL ELSE ro.[Name] END  as FirstName
						,    CASE WHEN ro.[Surname] = '' 
						THEN NULL ELSE ro.[Surname] END as Surname
				   ,CASE WHEN ro.[Name] = '' 
						THEN NULL ELSE ro.[Name] END 
						+ ' ' +
				   CASE WHEN ro.[Surname] = '' 
						THEN NULL ELSE ro.[Surname] END AS [Name]
				   ,CASE WHEN ro.[AppointmentDate] = '' 
						THEN NULL ELSE convert(varchar,ro.[AppointmentDate],113) END AS [AppointmentDate]
				   ,CASE WHEN ro.[IsActive] = 0 THEN 'No'  
						 WHEN ro.[IsActive] = '' THEN NULL   
						 WHEN ro.[IsActive] = 1 THEN 'Yes' END AS [IsActive]		
				    ,CASE WHEN ro.[IDNumber] = '' 
						THEN NULL ELSE ro.[IDNumber] END AS [IDNumber]
				   ,CASE WHEN ro.[SAIDNumber] = '' 
						THEN NULL ELSE ro.[SAIDNumber] END AS [SAIDNumber]
				   ,CASE WHEN ro.[ForeignIDNUmber] = '' 
						THEN NULL ELSE ro.[ForeignIDNUmber] END AS [ForeignIDNUmber]
						,CASE WHEN ro.ForeignPassportNumber = '' 
						THEN NULL ELSE ro.ForeignPassportNumber END AS ForeignPassportNumber
				     , RO.OwnershipPercentage AS SharesInterestPercentage
				   ,cde.Email AS EditUser
				   ,ro.EditDate AS EditDate				
					,(SELECT mdd.Name+', '+mds.Name
					 FROM [dbo].RequestOwnership mop
					 INNER JOIN MDSuburb mds  on mop.SuburbID = mds.SuburbID AND MOP.RequestOwnershipID = rO.RequestOwnershipID
					 inner join MDCity mdc on mds.CityID = mdc.CityID 
					 inner join MDMunicipality mdm on  mdc.MunicipalityID = mdm.MunicipalityID
					 inner join MDDistrict mdd on mdm.DistrictID =mdd.DistrictID)  OwnerSuburb 
					 ,(SELECT MDS.name 
					 FROM [dbo].RequestOwnership mop
					 INNER JOIN MDSuburb mds  on mop.SuburbID = mds.SuburbID AND MOP.RequestOwnershipID = rO.RequestOwnershipID
					 inner join MDCity mdc on mds.CityID = mdc.CityID 
					 inner join MDMunicipality mdm on  mdc.MunicipalityID = mdm.MunicipalityID
					 inner join MDDistrict mdd on mdm.DistrictID =mdd.DistrictID)  AS Suburb
				
					,CASE WHEN ro.IsOwner = 1 THEN 'Yes' WHEN  ro.IsOwner =0 THEN 'No' END AS IsOwner
				
					,CASE WHEN ro.CellphoneNumber = '' THEN NULL ELSE ro.CellphoneNumber END AS CellphoneNumber
					,CASE WHEN ro.Email	 = '' THEN NULL ELSE ro.Email END AS Email
					,CASE WHEN ro.GenderID	=1 THEN 'Male' WHEN ro.GenderID	= 2 THEN 'Female' ELSE NULL END AS Gender
					,CONVERT(VARCHAR(18),ro.OwnershipPercentage)  +'%' AS OwnershipPercentage
					,CASE WHEN ro.EthnicGroupID = 1 THEN 'Black African'
						  WHEN ro.EthnicGroupID = 2 THEN 'Indian'
						  WHEN ro.EthnicGroupID = 3 THEN 'Coloured'
						  WHEN ro.EthnicGroupID = 4 THEN 'Asian'
						  WHEN ro.EthnicGroupID = 5 THEN 'White'
						  ELSE NULL END AS EthnicGroup
					
					,  mt.DirectorTypeID
					,  RO.WorkPermitNumber
					,  rsi.SupplierNumber	
					,  ro.MasterOwnershipID	as cte1MasterOwnershipID
					,  ro.RequestOwnershipID as cte1RequestOwnershipID				
					,  ro.CreatedDate as masterEditDate	
					,  mdcry.CountryID 
				
	FROM    [dbo].RequestOwnership  ro 
	left join LinkRequestSupplierOwnership lrso 
	on lrso.RequestOwnershipID = ro.RequestOwnershipID	   
	left JOIN [dbo].[LinkRequestSupplierOwnership]  lmo
	ON ro.RequestOwnershipID = lmo.RequestOwnershipID
	left join MasterOwnership mo 
	on mo.MasterOwnershipID = ro.MasterOwnershipID
	left join  RequestSupplierIdentification rsi 
	on rsi.RequestSupplierIdentificationID = lmo.RequestSupplierIdentificationID
	left join MasterSupplierIdentification msi 
	on msi.MasterSupplierIdentificationID = rsi.MasterSupplierIdentificationID
	left JOIN [dbo].[MDCountry] mdcry  
	ON  mdcry.CountryID = mo.CountryID
	left JOIN [dbo].[MDIDType] mdit 
	ON  mdit.IDTypeID = ro.IDTypeID
	left JOIN [dbo].[MDDirectorStatus] mdds 
	ON  mdds.DirectorStatusID = ro.DirectorStatusID
	left join MDDirectorType mt 
	on mt.DirectorTypeID = ro.DirectorTypeID
	left JOIN  [dbo].[ContactDetails] cdc  
	ON   cdc.UserID = ro.CeatedUserID
	left JOIN  [dbo].[ContactDetails] cde  
	ON   cde.UserID = ro.EditUserID

					
						where 	msi.SupplierNumber	 = @SupplierNumber

)


, cte2 as (


   SELECT distinct  
   MDDemographics.name as Demotype,
    		 
   MDDemographics.DemographicsID, 
   LinkRequestOwnershipDemographics.RequestOwnershipID, 
   LinkMasterOwnershipDemographics.MasterOwnershipID
FROM     LinkMasterOwnershipDemographics left JOIN
                  LinkRequestOwnershipDemographics ON LinkMasterOwnershipDemographics.DemographicsID = LinkRequestOwnershipDemographics.DemographicsID left JOIN
                  MDDemographics ON LinkMasterOwnershipDemographics.DemographicsID = MDDemographics.DemographicsID
				
	
	)


	,cte3 as (
	 select  DISTINCT binary_checksum( 
	 CTE.DirectorType,
	 cte.firstname, 
	 cte.surname ,
	 cte.SAIDNumber, 
	 cte.ForeignIDNUmber, 
	 cte.ForeignPassportNumber ,
	 cte.IDType,    
	 CTE.DirectorStatus, 
	 cast(CTE.AppointmentDate as varchar) ,   
	CTE.Email, 
	CTE.CellphoneNumber, 
	CTE.IsOwner, 
	CTE.OwnershipPercentage, 
	CTE.Suburb, 
	CTE.EthnicGroup, 
	cte.gender,
	(SELECT  SUBSTRING((
														select distinct
														'; ' + c.Demotype AS [text()] 
														from cte2 c
														where c.RequestOwnershipID = cte.cte1RequestOwnershipID
																										
																					FOR XML PATH(''))
																					,3, 8000)
																					)
	) as checking,

    row_number() over (partition by cte1RequestOwnershipID  order by editdate desc) as roworder,
	(SELECT  SUBSTRING((
														select distinct
														'; ' + c.Demotype AS [text()] 
														from cte2 c
														where c.RequestOwnershipID = cte.cte1RequestOwnershipID
																										
																					FOR XML PATH(''))
																					,3, 8000)
																					)
																					as Demotype,
    CTE.SupplierNumber,
	cte.IsOwner,
	cte.EthnicGroup,
	cte.gender,
	cte.isactive,
	cte.Suburb,
	cte.cte1MasterOwnershipID, 
	cte.cte1RequestOwnershipID, 
	cte.firstname + ' ' + cte.surname as EntityName,
	cte.SAIDNumber, 
	cte.ForeignIDNUmber,
	cte.ForeignPassportNumber,  
	cte.IDType, 
	CTE.WorkPermitNumber, 	
    cte.cte1RequestOwnershipID as RequestID ,  
    CTE.DirectorType, 
    CTE.DirectorStatus, 
    CTE.AppointmentDate,  
    CTE.OwnershipPercentage, 
    CTE.EditDate, 
    cte.masterEditDate, 
    cte.EditUser
	

   from cte 
  -- LEFT join cte2 
  -- on  cte.cte1MasterOwnershipID = cte2.MasterOwnershipID +1
	 --and cte.SupplierNumber = @SupplierNumber 
	 )
,CTE4 AS (
	 select lag(CTE3.checking) OVER (ORDER BY CTE3.entityname ) AS Check2
	 ,coalesce(CTE3.demotype, 'No demographic type selected')  as DemoTypes
	 ,	 * 
	 from cte3 
 where  CTE3.roworder  =1 
 )

 --
 SELECT cte4.* FROM CTE4 


 order by  cte4.EditDate desc


	END
GO
