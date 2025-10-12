USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditAccreditationsNew]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe
-- Create date: 
-- Description:	Compliance history report
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditAccreditationsNew]

@SupplierNumber varchar (11)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
--declare @SupplierNumber varchar(11) = 'MAAA0000579'
DECLARE @SupplierIdentificationID INT 


SELECT
@SupplierIdentificationID = [MasterSupplierIdentificationID]
FROM
[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
WHERE
[SupplierNumber] = @SupplierNumber;


IF OBJECT_ID('tempdb..#t1') IS NOT NULL DROP TABLE #t1 --a

-- Get Supplier Identification ID from the suppliernumber
DECLARE @MastersupplieridentificationID INT = (SELECT TOP 1 MasterSupplierIdentificationID FROM MasterSupplierIdentification WHERE SupplierNumber = @SupplierNumber)

--Combine master and requests and give row numbers (row numbers used lower down to move between rows to check for changes on certain fields)
select Accreditations.* 
,Row_Number() over(order by MasterAccreditationID,StatusChangeDate ) RowNo
,Row_Number() over(partition by MasterAccreditationID order by MasterAccreditationID,StatusChangeDate ) RowNoPerAccred
into #t1
from
(
--Get the master records of all accreditations
select
msi.MasterSupplierIdentificationID
,msi.SupplierNumber
,ma.MasterAccreditationID
,0 as RequestAccreditationID
,ma.AccreditationBodyID
,ma.AccreditationNumber
,mda.Name AccreditationName
,ma.RegistrationDate
,ma.ExpiryDate
,mdas.Name AccreditationStatus
,case when LEFT(mA.Description, 2) = 'PE' THEN 
   RTRIM(LTRIM(substring(mA.Description, 4, len(mA.Description) - (CHARINDEX(mA.Description, 0, 3))))) ELSE	mA.Description END AS AccreditationDetail
,CASE c.IsPotentiallyEmerging when 1 then 'Yes' when 0 then 'No' else 'n/a' end as IsPotentiallyEmerging 
,ma.IsVerified
,cd.Email UserName
,ma.EditDate StatusChangeDate
,CASE ma.IsActive when 1 then 'Yes' when 0 then 'No' end as Status
,'Master' [Type]
,'Yes' StatusChange
, MT.AssessmentDate
, MT.Category
, MT.SubCategory
, MT.StarGrading
, MT.StatusText AS TGCSAStatus
, mt.Url
, mt.VerificationDate
from MasterSupplierIdentification msi
inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
inner join LinkMasterSupplierAccreditation la on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
inner join MasterAccreditation ma on ma.MasterAccreditationID=la.MasterAccreditationID
inner join MDAccreditationBody mda on mda.AccreditationBodyID=ma.AccreditationBodyID
inner join MDAccreditationStatus mdas on mdas.AccreditationStatusID=ma.StatusID
inner join ContactDetails cd on cd.UserID=ma.EditUser
left join MasterCIDBGradingInformation c on c.MasterAccreditationID=ma.MasterAccreditationID
left join MasterTGCSA mt on mt.MasterAccreditationID = ma.MasterAccreditationID
where msi.MasterSupplierIdentificationID = @MastersupplieridentificationID
--and ma.IsVerified=1
and ma.MasterAccreditationID <>0

union

--get all the requests that comes from masters (masteraccreditationid<>0)
select
rsi.MasterSupplierIdentificationID
,msi.SupplierNumber
,ra.MasterAccreditationID
,ra.RequestAccreditationID
,ra.AccreditationBodyID
,ra.AccreditationNumber
,mda.Name AccreditationName
,ra.RegistrationDate
,ra.ExpiryDate
,mdas.Name AccreditationStatus
,case when LEFT(RA.Description, 2) = 'PE' THEN 
   RTRIM(LTRIM(substring(RA.Description, 4, len(RA.Description) - (CHARINDEX(RA.Description, 0, 3))))) ELSE	RA.Description END AS AccreditationDetail
,CASE c.IsPotentiallyEmerging when 1 then 'Yes' when 0 then 'No' else 'n/a' end as IsPotentiallyEmerging 
,ra.IsVerified
,cd.Email UserName
,ra.EditDate StatusChangeDate
,CASE ra.IsActive when 1 then 'Yes' when 0 then 'No' end as Status
,'Request' [Type]
,null StatusChange
, MT.AssessmentDate
, MT.Category
, MT.SubCategory
, MT.StarGrading
, MT.StatusText AS TGCSAStatus
, mt.Url
, mt.VerificationDate
from request r
inner join LinkRequestSupplier lrs on lrs.RequestID=r.RequestID
inner join RequestSupplierIdentification rsi on rsi.RequestSupplierIdentificationID=lrs.RequestSupplierIdentificationID
inner join RequestDetail rd on rd.RequestID=r.RequestID
inner join LinkRequestAccreditation la on la.RequestDetailID=rd.RequestDetailID
inner join RequestAccreditation ra on ra.RequestAccreditationID=la.RequestAccreditationID
inner join MDAccreditationBody mda on mda.AccreditationBodyID=ra.AccreditationBodyID
inner join MDAccreditationStatus mdas on mdas.AccreditationStatusID=ra.StatusID
inner join ContactDetails cd on cd.UserID=ra.EditUser
inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=rsi.MasterSupplierIdentificationID
left join RequestCIDBGradingInformation c on c.RequestAccreditationID=ra.RequestAccreditationID
left join RequestTGCSA mt on mt.RequestAccreditationID = ra.RequestAccreditationID
where r.RequestStateID=5
and rsi.MasterSupplierIdentificationID=@MastersupplieridentificationID
and ra.MasterAccreditationID <> 0
--and ra.IsVerified=1
			
)Accreditations
order by MasterAccreditationID,StatusChangeDate desc

--Detect changes
--First case: all the same, thus No change
--Second case: Only type difference, thus Yes change
--Third case: Anything differ, thus Yes change
update a
set StatusChange = ( CASE WHEN     a.MasterAccreditationID=b.MasterAccreditationID
                    AND a.AccreditationNumber = b.AccreditationNumber 
					AND a.AccreditationBodyID = b.AccreditationBodyID   
                    AND a.RegistrationDate =b.RegistrationDate
					AND a.ExpiryDate =b.ExpiryDate
					AND a.IsPotentiallyEmerging =b.IsPotentiallyEmerging
					AND isnull(a.AccreditationDetail,'') =isnull(b.AccreditationDetail,'')
					AND a.AccreditationStatus =b.AccreditationStatus
					AND a.Status = b.Status
                    AND a.[Type] = b.[Type]  
					AND A.AssessmentDate =	 B.AssessmentDate
					AND A.Category =		 B.Category
					AND A.SubCategory =		 B.SubCategory
					AND A.StarGrading =		 B.StarGrading
					AND A.TGCSAStatus  =	 B.TGCSAStatus
					AND A.Url =				 B.Url
					AND A.VerificationDate = B.VerificationDate 
					 THEN 'No'
        WHEN     a.MasterAccreditationID=b.MasterAccreditationID
                    AND a.AccreditationNumber = b.AccreditationNumber
					AND a.AccreditationBodyID = b.AccreditationBodyID     
                    AND a.RegistrationDate =b.RegistrationDate
					AND a.ExpiryDate =b.ExpiryDate
					AND a.IsPotentiallyEmerging =b.IsPotentiallyEmerging
					AND isnull(a.AccreditationDetail,'') =isnull(b.AccreditationDetail,'')
					AND a.AccreditationStatus =b.AccreditationStatus
					AND a.Status = b.Status
                    AND a.[Type] <>b.[Type] 
					AND A.AssessmentDate =	 B.AssessmentDate
					AND A.Category =		 B.Category
					AND A.SubCategory =		 B.SubCategory
					AND A.StarGrading =		 B.StarGrading
					AND A.TGCSAStatus  =	 B.TGCSAStatus
					AND A.Url =				 B.Url
					AND A.VerificationDate = B.VerificationDate 
					THEN 'Yes' -- added type so that master and request is detected as change so that master always show
        WHEN     a.MasterAccreditationID=b.MasterAccreditationID
            AND (a.AccreditationNumber <> b.AccreditationNumber
					OR a.AccreditationBodyID <> b.AccreditationBodyID    
                    OR a.RegistrationDate <> b.RegistrationDate
					OR a.ExpiryDate <> b.ExpiryDate
					OR a.IsPotentiallyEmerging <>b.IsPotentiallyEmerging
					OR isnull(a.AccreditationDetail,'') <>isnull(b.AccreditationDetail,'')
					OR a.AccreditationStatus <>b.AccreditationStatus
					OR a.Status <> b.Status
					OR A.AssessmentDate <>	 B.AssessmentDate
					OR A.Category <>		 B.Category
					OR A.SubCategory <>		 B.SubCategory
					OR A.StarGrading <>		 B.StarGrading
					OR A.TGCSAStatus  <>	 B.TGCSAStatus
					OR A.Url <>				 B.Url
					OR A.VerificationDate <> B.VerificationDate 
					)  THEN 'Yes' end)
FROM #t1 a
inner join #t1 b
on a.RowNo = b.RowNo - 1 and a.MasterAccreditationID = b.MasterAccreditationID -- need to check both row no and because there can be more than one masteraccred
			  
-- fakes a yes on the first request when there are other requests that are different
-- logic is: if there are more than one row that indicates change (as in master and at least one request that is different), then set the very first request as 'yes'
Update t1	
set StatusChange = 'Yes' 
--select *
from #t1 t1
inner join 
(
--get all masteraccred with more than one row (as in, not only a master, but a request that has changed)
select count(*) CountRows,MasterAccreditationID
from #t1
where StatusChange ='Yes'
group by MasterAccreditationID
having count(*)>1
)CheckCount on CheckCount.MasterAccreditationID=t1.MasterAccreditationID and RowNoPerAccred=1
			
-- there is a scenario where a CIDB accred might have been non ver in past (thus requests that are non ver) but are verified now, and thus only the requests come up and in this case they should show
-- logic is: if there are more than one row, no master, only request and no Yes then mark as Yes
if exists (select * from #t1) -- there are rows
and not exists (select * from #t1 where [Type]='Master') -- no masters
and exists (select * from #t1 where [Type]='Request') -- only requests
and not exists (select * from #t1 where StatusChange='Yes') -- no records with a Yes
begin
Update #t1 set StatusChange = 'Yes' 
end
       



--Get the results where there are only changes (NULL as well because it is the first one
select 
SupplierNumber
,MasterAccreditationID
,RequestAccreditationID
,AccreditationBodyID
,AccreditationName
,AccreditationNumber
,RegistrationDate
,ExpiryDate
,IsPotentiallyEmerging
,AccreditationDetail
,AccreditationStatus
,IsVerified
,StatusChangeDate
,StatusChange
,UserName
,Type
,Status 
,AssessmentDate
,Category
,SubCategory
,StarGrading
,TGCSAStatus
,Url
,VerificationDate

from #t1
where (StatusChange ='Yes'
)
ORDER BY 
MasterAccreditationID, StatusChangeDate desc

end

GO
