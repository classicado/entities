USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierOwnership_REV]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get SupplierOwnership Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierOwnership_REV]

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



  	--declare @SupplierNumber varchar (11) = 'MAAA0000003'

	;with data as (select 
					MasterOwnershipID
				   ,MasterSupplierIdentificationID
				   ,[DirectorType]
				   ,[Director status]
				   ,[Country]
				   ,[South African identification number]
				   ,[Name(s)]
				   ,[Surname]
				   ,[Appointment Date]
				   ,[Owner]
				   ,[Active]
				   ,[Created By]
				   ,[Created Date]
				   ,[Edit Date]
				   ,[Edit By]

from 
(
		
		 SELECT    
				         row_number() over (partition by i.MasterSupplierIdentificationID order by i.MasterSupplierIdentificationID) as RNKRW				   
					
						, mo.SAIDNumber as [South African identification number]
						, mo.AppointmentDate AS [Appointment Date]
						, mo.Name AS [Name(s)]
						, mo.Surname
						, mc.Name AS Country
						, CASE mo.IsOwner WHEN 0 THEN 'No' WHEN 1 THEN 'Yes' END AS [Owner]	
						 , mo.CreatedDate  as [Created Date]
	                     , cdc.Email AS [Created By]
						 , mo.EditDate AS [Edit Date]
						 , cde.Email AS [Edit By]
						 , ds.IsActive	AS Active		  
					     , mo.MasterOwnershipID
					     , i.MasterSupplierIdentificationID	
						
						 ,(CAST((SELECT STUFF((SELECT 
						',' + Y.[Name]
					 FROM [dbo].[MasterOwnershipDirectorType] Z
					 INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
					 WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
					 and z.DirectorTypeID not in (6,8)
					 GROUP BY Y.[Name]
					 ORDER BY Y.[Name]
				     FOR XML PATH('')), 1, 1, '')) AS VARCHAR(500))) AS [DirectorType]				 			
				    ,ds.Name AS [Director status]		
									
						
										
		   FROM    [dbo].[MasterOwnership]  mo  WITH (NOLOCK)
				INNER JOIN [dbo].[LinkMasterSupplierOwnership]  ld 
					 ON  mo.MasterOwnershipID= ld.MasterOwnershipID
						INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								@SupplierNumber = SupplierNumber)
								--AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber)
						   i ON i.[MasterSupplierIdentificationID] = ld.MasterSupplierID
		 INNER JOIN [dbo].[MDCountry] mc  WITH (NOLOCK)
			   ON  mc.CountryID = mo.CountryID
		 INNER JOIN [dbo].[MDIDType] tt  WITH (NOLOCK)
			   ON  tt.IDTypeID = mo.IDTypeID
		 INNER JOIN [dbo].[MDDirectorStatus] ds  WITH (NOLOCK)
			   ON  ds.DirectorStatusID = mo.DirectorStatusID
			   AND mo.DirectorStatusID NOT IN (7,10)
		 INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = mo.CeatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON   cde.UserID = mo.EditUserID 
							) x WHERE X.RNKRW = 1
	)
		--	select * from data


	
, directorid as (select MasterOwnershipID
					,SupplierFlagTypeID	
					,[Identification Type]	as [South African identification number]	
					, RestrictedSupplierFlagType
					,SupplierFlagDescription
					,[Restricted Supplier]	
					,[Restriction Last Verification Date]  
				   ,[Government Employee]
				   ,[Government Employee Last Verification Date]
				   ,[Identification Type]
				   ,[SA identification number Verified]
				   , [SA identification number verification date]
				   ,[DirectorType]
				   ,[Director status]
				   ,[Country]
				   ,[Name(s)]
				   ,[Surname]
				   ,[Appointment Date]
				   ,[Owner]
				   ,[Active]
				   ,[Created By]
				   ,[Created Date]
				   ,[Edit Date]
				   ,[Edit By]


from (


			   select   d.DirectorType, d.[Director status], d.[Name(s)], d.Surname, d.Country, d.[Appointment Date], d.Owner, d.[Created By],d.[Created Date], d.[Edit By], d.[Edit Date], d.Active,
			     mo.MasterOwnershipID
				 ,msf.SupplierFlagTypeID
			    ,mdit.Name as  [Identification Type]
				,mdsf.name AS RestrictedSupplierFlagType
				,mdsf.[Description] AS SupplierFlagDescription
				, CASE WHEN MSF.Value = 1 AND SupplierFlagTypeID = 2 THEN 'Yes' ELSE 'No' END AS [Restricted Supplier]
				, CASE WHEN MSF.LastValidationDate  = '1900-01-01 00:00:00.000' THEN NULL  ELSE CONVERT (VARCHAR,MSF.LastValidationDate,113)   END AS [Restriction Last Verification Date]
				, 	CASE WHEN msf.Value = 1 THEN 'Yes' 
								WHEN msf.Value = 0 THEN 'No' 
								END AS [Government Employee]		
								
			
				
				,(SELECT  TOP 1     CONVERT (VARCHAR,LastValidationDate,113) 
FROM            MasterSupplierFlag  where  subsetid = 6 AND  @SupplierNumber = (SELECT
						SupplierNumber
					FROM
						[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
					WHERE
						SupplierNumber = @SupplierNumber)
					 ORDER BY SupplierFlagTypeID 
					  )
		 AS [Government Employee Last Verification Date]


				
				, CASE msf.Value WHEN 1 THEN 'Yes' WHEN 0 THEN 'No' ELSE NULL 
                  END AS [SA identification number Verified]
				,(SELECT  TOP 1     CONVERT (VARCHAR,LastValidationDate,113) 
FROM            MasterSupplierFlag  where  subsetid = 6 AND  @SupplierNumber = (SELECT
						SupplierNumber
					FROM
						[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
					WHERE
						SupplierNumber = @SupplierNumber)
					 ORDER BY SupplierFlagTypeID 
					  ) AS [SA identification number verification date]
			from MasterSupplierFlag msf
			inner join  MDSubset  mdssf
			on (msf.SubsetID = mdssf.SubsetID
			AND msf.SubsetID = 6)
			INNER JOIN MasterOwnership mo
			on mo.MasterOwnershipID = msf.MasterSubsetID
			AND mo.MasterOwnershipID = (select top 1 MasterOwnershipID from data)
			inner join MDSupplierFlag mdsf
			on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
			and mdsf.SupplierFlagID = 2
			LEFT join MDRestrictedSuppliers mdrs
			on mdrs.IdentificationNumber = mo.SAIDNumber
			INNER JOIN [dbo].[MDIDType] mdit  WITH (NOLOCK)
			   ON  mdit.IDTypeID = mo.IDTypeID
			   left join data d on d.MasterOwnershipID = mo.MasterOwnershipID
			   --where @SupplierIdentificationID = MasterSupplierIdentificationid
			   
		group by mdit.Name
				 ,mo.isOwner
				,mdsf.name
				,mdsf.[Description]
				,msf.Value 
				,SupplierFlagTypeID 
				,mo.LastValidationDate
				,msf.LastValidationDate
				,MSF.SupplierFlagTypeID
				,mo.MasterOwnershipID
				,d.DirectorType, d.[Director status], d.[Name(s)], d.Surname, d.Country, d.[Appointment Date], d.Owner, d.[Created By],d.[Created Date], d.[Edit By], d.[Edit Date], d.Active
				
				) x

			   )

select * from directorid
		option (recompile)
		


    END
GO
