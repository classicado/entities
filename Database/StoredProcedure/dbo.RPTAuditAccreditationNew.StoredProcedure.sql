USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditAccreditationNew]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe Schoeman
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditAccreditationNew]

@SupplierNumber varchar (11)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Supplier Identification ID --
       DECLARE @SupplierIdentificationID INT 


        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;




;with cte as (

		            select distinct
					
					
					
					 binary_checksum(ab.AccreditationBodyID,  ra.AccreditationNumber,  ra.RegistrationDate, ra.ExpiryDate, ra.Description,  mdas.name, ra.isActive ) as [CheckSumMaster]
					, lead( binary_checksum(ab.AccreditationBodyID,  ra.AccreditationNumber,  ra.RegistrationDate, ra.ExpiryDate, ra.Description,  mdas.name, ra.isActive )) over (partition by ra.RequestAccreditationID order by ra.EditDate desc) as [CheckSumMaster2]							 
			       ,  ra.MasterAccreditationID
					, ra.RequestAccreditationID
				  ,  ra.AccreditationNumber	
				  ,  ra.IsVerified as requestIsVerified
				  ,  rsi.SupplierNumber	 as RequestSupplierNumber 			
				  ,  ra.Description AS RequestDescription
				  ,  ra.EditDate AS RequestDate
				  ,  ra.ExpiryDate as requestExpiryDate
				  ,  ma.ExpiryDate as masteExpiryDate
				  ,  ra.IsActive as requestIsActive
				   ,  cast(ISNULL( Ra.RegistrationDate, '1900-01-01 00:00:00') as datetime) AS RegistrationDate
				  ,  cast(ISNULL( Ra.ExpiryDate, '1900-01-01 00:00:00' ) as datetime)  AS ExpiryDate 
				  ,  case when ra.LastVerificationDate like '%Jan  1 1900 12:00%' then '' else ra.LastVerificationDate end
				     AS LastVerificationDate				
				  ,  ra.StatusID as requestStatusId				
				  ,  ab.Name as AccreditationName
				  ,  ab.AccreditationBodyID
				  ,  rgi.IsPotentiallyEmerging				 
				  ,  rsi.SupplierNumber
				  ,  ra.EditDate  as StatusChangeDate
				  ,  ra.StatusID
				  ,  rsi.MasterSupplierIdentificationID
				  ,  mdas.name as AccreditationStatus		
		
				

				
		
from  request r
  left join LinkRequestSupplier lrs on lrs.RequestID  =  r.RequestID 
  left join RequestDetail rd on rd.RequestID = r.RequestID  
  left join MDRequestAction mra on mra.RequestActionID=rd.RequestDetailActionID 
  inner join  LinkRequestSupplierAccreditation lrsa on lrsa.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID 
  left join requestsupplieridentification rsi on rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
  inner JOIN   (SELECT
                        supplierNumber , MasterSupplierIdentificationID
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        SupplierNumber = @SupplierNumber  and 	MasterSupplierIdentificationID = @SupplierIdentificationID					                  
                   ) msi ON msi.[MasterSupplierIdentificationID] = rsi.MasterSupplierIdentificationID
				   left join RequestAccreditation  ra on ra.RequestAccreditationID = lrsa.RequestAccreditationID
  left JOIN RequestCIDBGradingInformation rgi on rgi.RequestAccreditationID = ra.RequestAccreditationID
  left join  MasterAccreditation ma on ra.MasterAccreditationID = ma.MasterAccreditationID	
  left join MDAccreditationBody ab on ab.AccreditationBodyID = ra.AccreditationBodyID  
  left join MDAccreditationStatus mdas on mdas.AccreditationStatusID = ra.StatusID
  
    where 
	r.RequestStateID = 5 	
	)
	
	select * from cte
 outer apply
 (select * from (
 
  select distinct TOP 1
					
					
					
					 binary_checksum(ab.AccreditationBodyID,  ma.AccreditationNumber,  ma.RegistrationDate, ma.ExpiryDate, ma.Description,  mdas.name, ma.isActive) as [CheckSumMaster] 
					 , lead( binary_checksum(ab.AccreditationBodyID,  ra.AccreditationNumber,  ra.RegistrationDate, ra.ExpiryDate, ra.Description,  mdas.name, ra.isActive )) over (partition by ra.RequestAccreditationID order by ra.EditDate desc) as [CheckSumMaster2]	 							 
			       ,  ma.MasterAccreditationID
					, ra.RequestAccreditationID
				  ,  ma.AccreditationNumber	
				  ,  ma.IsVerified as requestIsVerified
				  ,  msi.SupplierNumber	 as RequestSupplierNumber 			
				  ,  ma.Description AS RequestDescription
				  ,  RA.EditDate AS RequestDate
				  ,  Ra.ExpiryDate as requestExpiryDate
				  ,  Ma.ExpiryDate as masteExpiryDate
				  ,  ma.IsActive as requestIsActive
			      ,  cast(ISNULL( ma.RegistrationDate, '1900-01-01 00:00:00') as datetime) AS RegistrationDate
				  ,  cast(ISNULL( ma.ExpiryDate, '1900-01-01 00:00:00' ) as datetime)  AS ExpiryDate 
				  ,  case when ma.LastVerificationDate like '%Jan  1 1900 12:00%' then '1900-01-01 00:00:00' else ma.LastVerificationDate end
				     AS LastVerificationDate
				  ,  ma.StatusID as requestStatusId				
				  ,  ab.Name as AccreditationName
				  ,  ab.AccreditationBodyID
				  ,  rgi.IsPotentiallyEmerging				 
				  ,  msi.SupplierNumber
				  ,  ma.editdate  
				     as StatusChangeDate
				  ,  ma.StatusID
				  ,  msi.MasterSupplierIdentificationID
				  ,  mdas.name as AccreditationStatus
			 
				

				
		
from  request r
  left join LinkRequestSupplier lrs on lrs.RequestID  =  r.RequestID 
  left join RequestDetail rd on rd.RequestID = r.RequestID  
  left join MDRequestAction mra on mra.RequestActionID=rd.RequestDetailActionID 

  inner join  LinkrequestSupplierAccreditation lrsa on lrsa.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID 
  inner JOIN   (SELECT
                        supplierNumber , MasterSupplierIdentificationID
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        SupplierNumber = @SupplierNumber  and 	MasterSupplierIdentificationID = @SupplierIdentificationID					                  
                   ) msi ON msi.[MasterSupplierIdentificationID] = msi.MasterSupplierIdentificationID
				   left join RequestAccreditation  ra on ra.RequestAccreditationID = lrsa.RequestAccreditationID
  left JOIN RequestCIDBGradingInformation rgi on rgi.RequestAccreditationID = ra.RequestAccreditationID
  left join  MasterAccreditation ma on ra.MasterAccreditationID = ma.MasterAccreditationID	
  left join MDAccreditationBody ab on ab.AccreditationBodyID = ra.AccreditationBodyID  
  left join MDAccreditationStatus mdas on mdas.code = ra.StatusID
  
    where 
	r.RequestStateID = 5 
and ma.MasterAccreditationID is not null

	
	 ) x 
	 ) y 
	 
	where y.MasterSupplierIdentificationID =  cte.MasterSupplierIdentificationID
	
	and cte.CheckSumMaster = cte.CheckSumMaster2


order by     y.RequestAccreditationID desc , y.AccreditationName 

END

GO
