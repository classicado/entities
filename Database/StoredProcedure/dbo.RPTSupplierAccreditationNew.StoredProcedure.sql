USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierAccreditationNew]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe Schoeman
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierAccreditationNew]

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
            [SupplierNumber] = @SupplierNumber;

			
		      
--Declare @SupplierNumber varchar(50)  = 'MAAA0000461'




;with cte as(	  

		  select * from(select
DISTINCT 
		

				  case l.IsPotentiallyEmerging when 1 then 'Yes' else 'N/A' end 
				  as PotentiallyEmerging
				  
            ,(SELECT  SUBSTRING((
														select distinct
														  mac.code + LEFT(mag.Description, 1) + ';'  +  char(10) AS [text()] 
														    from MasterSupplierIdentification msi
  left join LinkMasterSupplierAccreditation la on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
  left join LinkMasterSupplierAccreditationGrade lag on lag.MasterSupplierAccreditationID=ma.MasterAccreditationID
  left join LinkMasterSupplierAccreditationClass lac on lac.LinkMasterSupplierAccreditationGradeID=lag.LinkMasterSupplierAccreditationGradeID
  left join MDAccreditationGrade MAG on MAG.AccreditationGradeID=lag.AccreditationGradeID
  left join MDAccreditationClass MAC on MAC.AccreditationClassID=lac.AccreditationClassID where msi.SupplierNumber = @SupplierNumber
														
 											
																										
																					FOR XML PATH(''))
																					, 1, 8000)
																					)
																			 as Grading

				  , MAC.Code AS CLASSCODE			
				  
				  , LEFT(mag.Description, 1)  AS GradingCode
			      ,das.name as StatusDescription
				  ,mdb.name as AccreditationName	
				  ,ma.AccreditationNumber as accreditNr				  			 
				  ,MA.EditDate AS MasterEditdate
				  ,ma.IsVerified
				  ,mas.Name as AccreditationBody
				  ,msi.SupplierNumber as SupplierNr
				  , MA.Description AS RequestDescription
		 from MasterSupplierIdentification msi
  left join LinkMasterSupplierAccreditation la on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
  left join MasterAccreditation ma on ma.MasterAccreditationID=la.MasterAccreditationID
  left join MDAccreditationBody mdb on mdb.AccreditationBodyID=ma.AccreditationBodyID
  left join LinkMasterSupplierAccreditationGrade lag on lag.MasterSupplierAccreditationID=ma.MasterAccreditationID
  left join LinkMasterSupplierAccreditationClass lac on lac.LinkMasterSupplierAccreditationGradeID=lag.LinkMasterSupplierAccreditationGradeID
  left join MDAccreditationGrade MAG on MAG.AccreditationGradeID=lag.AccreditationGradeID
  left join MDAccreditationClass MAC on MAC.AccreditationClassID=lac.AccreditationClassID
  LEFT JOIN MasterCIDBGradingInformation L ON L.MasterAccreditationID = MA.MasterAccreditationID
  LEFT JOIN MDAccreditationBody MAS ON MAS.AccreditationBodyID = MA.AccreditationBodyID
left join mdaccreditationstatus das on das.AccreditationStatusID = ma.StatusID
where msi.SupplierNumber = @SupplierNumber 
)a

--) select * from cte


left join (

			SELECT 
			distinct 
			--rank() over (partition by ra.AccreditationNumber order by ra.AccreditationNumber) as rownr
	 
			--, 
			ra.EditDate AS RequestDate, ra.AccreditationNumber, ra.ExpiryDate, ra.IsActive, ra.RegistrationDate , msi.SupplierNumber,

                  ra.Description AS requestdesc,   case ra.LastVerificationDate when 'Jan  1 1900 12:00AM' then '' else ra.LastVerificationDate end
				   AS LastVerificationDate, ra.RequestAccreditationID, 
                  ra.StatusID
				
FROM              LinkMasterSupplierAccreditation AS lmsa INNER JOIN
                  RequestAccreditation AS ra ON lmsa.MasterAccreditationID = ra.MasterAccreditationID 
				  left join (select suppliernumber, MasterSupplierIdentificationID from MasterSupplierIdentification where suppliernumber = @SupplierNumber) msi on msi.MasterSupplierIdentificationID = lmsa.MasterSupplierIdentificationID
		where ExpiryDate > getdate() --and ra.StatusID = 1

	) 
	y on 
	--y.AccreditationNumber = a.accreditNr and 
	y.SupplierNumber = a.SupplierNr

--	)	select * from cte order by RequestAccreditationID

	)	


, cte2 as(
   
    select rank() over (partition by AccreditationNumber order by RequestAccreditationID) as rw
	, cast(HASHBYTES('MD2',   CONVERT(nvarchar(max), AccreditationNumber) ) as varbinary)  +
	cast(HASHBYTES('MD2',     CONVERT(nvarchar(max), AccreditationName)  ) as varbinary)  +
	cast(HASHBYTES('MD2',     CONVERT(nvarchar(max), RegistrationDate)  ) as varbinary) +
	cast(HASHBYTES('MD2',     CONVERT(nvarchar(max), ExpiryDate)  ) as varbinary) +
	cast(HASHBYTES('MD2',     CONVERT(nvarchar(max), requestdesc)  ) as varbinary) +
	cast(HASHBYTES('MD2',     CONVERT(nvarchar(max), IsActive)  ) as varbinary) 
		
	as originalHash

	, lag(cast(HASHBYTES('MD2',  CONVERT(nvarchar(max),AccreditationNumber)  ) as varbinary)  +
	cast(HASHBYTES('MD2',  CONVERT(nvarchar(max),AccreditationName)  ) as varbinary)  +
	cast(HASHBYTES('MD2',  CONVERT(nvarchar(max),RegistrationDate)  ) as varbinary) +
	cast(HASHBYTES('MD2',  CONVERT(nvarchar(max),ExpiryDate)  ) as varbinary) +
	cast(HASHBYTES('MD2',  CONVERT(nvarchar(max),requestdesc)  ) as varbinary) +
	cast(HASHBYTES('MD2',  CONVERT(nvarchar(max),IsActive)  ) as varbinary) )
	over (order by RequestAccreditationID)
	as newHash
    
      , cte.accreditNr, AccreditationName,  cte.StatusDescription, requestdesc, RegistrationDate,  ExpiryDate, IsActive, cte.PotentiallyEmerging, cte.Grading, cte.MasterEditdate, cte.AccreditationBody, cte.SupplierNr, RequestAccreditationID, RequestDate, cte.RequestDescription
    FROM
        cte 
      

	)
	
select * from cte2 where originalhash <> newhash

end

GO
