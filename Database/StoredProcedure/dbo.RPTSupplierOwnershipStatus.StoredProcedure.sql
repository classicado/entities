USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierOwnershipStatus]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe Schoeman
--Usage:		EXEC [dbo].[RPTSupplierOwnershipStatus] 'MAAA0000006', 'CFAC82CD-A949-44F5-8C68-E58E0591BB9A'
-- =======================================================================
--==================================================================

CREATE PROCEDURE [dbo].[RPTSupplierOwnershipStatus]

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



  	--declare @SupplierNumber varchar (11) = 'MAAA0000003'

;with cte as (

select dense_rank() over (partition by ro.MasterOwnershipID order by ro.CreatedDate desc) as IndexRow,
ro.MasterOwnershipID as RequestOwnershipId,  
mdt.Name as DirectorTypeDesc, 
mdt.DirectorTypeID, 
mds.name as DirectorStatusDesc, 
mds.DirectorStatusID, 
ro.Name as Firstname, 
ro.Surname, 
ro.IsActive, 
ro.IsOwner, 
ro.CreatedDate as RequestCreatedDate, 
ro.EditDate as LastStatusUpdateDate 
from RequestOwnershipDirectorType rod

inner join mDDirectorType mdt 
on mdt.DirectorTypeID = rod.DirectorTypeID

inner join  LinkRequestOwnership lro 
on lro.RequestOwnershipID = rod.RequestOwnershipID

inner join requestOwnership ro  
on ro.RequestOwnershipID = rod.RequestOwnershipID

inner join MDDirectorStatus mds 
on mds.DirectorStatusID = ro.DirectorStatusID

where mdt.DirectorTypeID in (1,2,35)
)

select distinct * from cte

OUTER apply(

select distinct  
--cte.IndexRow, 
o.MasterOwnershipID,  
o.CreatedDate as MasterDate, 
o.EditDate, 
i.SupplierNumber, 
o.LastValidationDate 

from masterSupplierIdentification i 

inner join LinkMasterSupplierOwnership lmo 
on lmo.MasterSupplierID = i.MasterSupplierIdentificationID

inner join masterOwnership o 
on o.MasterOwnershipID = lmo.MasterOwnershipID 

inner JOIN MasterOwnershipDirectorType T 
ON T.MasterOwnershipID = LMO.MasterOwnershipID

WHERE I.SupplierNumber = @SupplierNumber

) x where cte.RequestOwnershipId = x.MasterOwnershipID AND x.MasterDate < cte.LastStatusUpdateDate OR (X.MasterDate = CTE.RequestCreatedDate)
--and x.SupplierNumber = 'MAAA0000343'
--and indexrow = 1
order by 
x.LastValidationDate DESC


option (Recompile)
		


    END
GO
