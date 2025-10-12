USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditAccreditationVerifiedv2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe
-- Create date: 
-- Description:	Compliance history report
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditAccreditationVerifiedv2]

@SupplierNumber varchar (11)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

	--declare @SupplierNumber varchar (11) = 'MAAA0000490'

		
       DECLARE @SupplierIdentificationID INT 


        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;


--IF OBJECT_ID('tempdb..#t1') IS NOT NULL DROP TABLE #t1 --a

-- Get Supplier Identification ID from the suppliernumber
DECLARE @MastersupplieridentificationID INT = (SELECT TOP 1 MasterSupplierIdentificationID FROM MasterSupplierIdentification WHERE SupplierNumber = @SupplierNumber)

;WITH CTE AS(
select Accreditations.* 
       ,row_number() over(partition  by MasterAccreditationID  order by StatusChangeDate DESC ) RowNo
	   ,row_number() over(partition by  Type, MasterAccreditationID,StatusChangeDate  order by StatusChangeDate desc) RowNoPerAccred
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
			,isnull(ma.Description, '') as AccreditationDetail
			,CASE c.IsPotentiallyEmerging when 1 then 'Yes' when 0 then 'No' else 'n/a' end as IsPotentiallyEmerging 
			,ma.IsVerified
			,cd.Email UserName
			,ma.EditDate StatusChangeDate
			,CASE ma.IsActive when 1 then 'Yes' when 0 then 'No' end as Status
			,'Master' [Type]
			,'Yes' StatusChange
				   , tg.AssessmentDate
				   , tg.Category
				   , tg.SubCategory
				   , tg.StarGrading
				   , tg.StatusText as  TGCSAAccreditationStatus
				   , tg.Url
				   , tg.VerificationDate
		from MasterSupplierIdentification msi
		inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
		inner join LinkMasterSupplierAccreditation la on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
		inner join MasterAccreditation ma on ma.MasterAccreditationID=la.MasterAccreditationID
		inner join MDAccreditationBody mda on mda.AccreditationBodyID=ma.AccreditationBodyID
		inner join MDAccreditationStatus mdas on mdas.AccreditationStatusID=ma.StatusID
		inner join ContactDetails cd on cd.UserID=ma.EditUser
		left join MasterCIDBGradingInformation c on c.MasterAccreditationID=ma.MasterAccreditationID
		left join MasterTGCSA tg on tg.MasterAccreditationID = ma.MasterAccreditationID
		where msi.MasterSupplierIdentificationID = @MastersupplieridentificationID
			and ma.IsVerified=1
			--and ma.MasterAccreditationID <>0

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
			,isnull(ra.Description, '') as AccreditationDetail
			,CASE c.IsPotentiallyEmerging when 1 then 'Yes' when 0 then 'No' else 'n/a' end as IsPotentiallyEmerging 
			,ra.IsVerified
			,cd.Email UserName
			,ra.EditDate StatusChangeDate
			,CASE ra.IsActive when 1 then 'Yes' when 0 then 'No' end as Status
			,'Request' [Type]
			,null StatusChange
			,tg.AssessmentDate
	       , tg.Category
	       , tg.SubCategory
	       , tg.StarGrading
	       , tg.StatusText as TGCSAAccreditationStatus
	       , tg.Url
	       , tg.VerificationDate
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
		left join RequestTGCSA tg on tg.RequestAccreditationID = ra.RequestAccreditationID
		where r.RequestStateID=5
			and rsi.MasterSupplierIdentificationID=@MastersupplieridentificationID
			--and ra.MasterAccreditationID <> 0
			and ra.IsVerified=1

			)			
Accreditations

)


, CTE2 AS (
SELECT BINARY_CHECKSUM ( B.AccreditationNumber 
						,B.AccreditationName
						,B.RegistrationDate 
						,B.ExpiryDate 
						,B.IsPotentiallyEmerging 
					    ,B.AccreditationDetail
						,B.AccreditationStatus	
						,B.[Type] ) AS CHECKING
					    ,B.SupplierNumber
					    ,B.MasterAccreditationID
					    ,B.RequestAccreditationID
					    ,B.AccreditationBodyID
					    ,B.AccreditationName
                        ,B.AccreditationNumber
                        ,B.RegistrationDate
                        ,B.ExpiryDate
					    ,B.IsPotentiallyEmerging
					    ,B.AccreditationDetail
						,b.AccreditationStatus
					    ,B.IsVerified
					    ,B.StatusChangeDate
					    ,B.StatusChange
					    ,B.UserName
					    ,B.Type
					    ,B.Status 
						,B.RowNo
						,b.RowNoPerAccred
						,b.AssessmentDate
						,b.Category
						,b.SubCategory
						,b.StarGrading
						,b.TGCSAAccreditationStatus
						,b.Url
						,b.VerificationDate
						
						FROM CTE  B

						) 

						SELECT distinct dense_rank() over (partition by  a.accreditationbodyid, a.type order by  b.statuschangedate desc) as heading,
						  a.* FROM CTE2 A LEFT JOIN CTE2 B ON
						 A.RowNo = B.RowNo -1
				
						 and a.MasterAccreditationID = b.MasterAccreditationID
						 WHERE 
						 a.SUPPLIERNUMBER IS NOT NULL 
						 AND  A.CHECKING <> B.CHECKING
						ORDER BY  AccreditationName , A.Type, a.StatusChangeDate DESC


					

	end

GO
