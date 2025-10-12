USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierAccreditationV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierAccreditationV2]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
--declare @SupplierNumber varchar(11)  = 'MAAA0000491'

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;
			
		      

;WITH LABEL AS(

SELECT 
 
				
				  dense_rank() OVER (order by MA.editdate desc
				 
				  ) 
				  AS label

				  , (SELECT cd.Email 
				  FROM ContactDetails cd 
				  where cd.UserID=ma.CreatedUserID
				  )  
				  as [Created by]

				  ,	(SELECT cd.Email 
				  FROM ContactDetails cd 
				  where cd.UserID=ma.EditUser
				  ) 
				  [Edit by] 

				  ,  case l.IsPotentiallyEmerging when 1 then 'Yes' WHEN 0 then 'No' 
				  else 'N/A' end 
				  as PotentiallyEmerging

				  , (
				  select userid 
				  from contactdetails cd 
				  where cd.UserID= ma.EditUser
				  ) 
				  as [Used ID]

				  , mag.Name AS  GRADEDESC

				  , MAG.name AS GRADECODE

				  , MAC.Code AS CLASSCODE

				  , MAC.name  AS CLASSDESC
				  , mdb.description as CodeDescription

				  , LEFT(mag.Description, 1)  AS GradingCode

                  , mac.Code  + ' - ' +  mac.Description AS [Code for class of work]

				  , das.name as [Accreditation Status]

				  , mdb.Code AS [Accreditation Code] 

				  , mdb.name as AccreditationName
				  
                  , MSI.SupplierNumber

				  , case ma.LastVerificationDate when 'Jan  1 1900 12:00AM' then '' else ma.LastVerificationDate end
				   AS LastVerificationDate_1

				   ,ma.LastVerificationDate

				  , ma.Description AS MASTERDESCRIPTION

				  , MA.AccreditationNumber

				  , cast(ma.RegistrationDate as datetime) AS RegistrationDate

				  , cast(ma.ExpiryDate as datetime) AS ExpiryDate

				  , MA.IsActive 

				  , ma.StatusID

				  , cast(MA.EditDate as datetime) AS EditDate

				  , cast(ma.CreatedDate as datetime) as CreatedDate

				  ,ma.IsVerified

				  ,mdb.Name as AccreditationBody
				  ,ma.MasterAccreditationID
				   , MT.AssessmentDate
				   , MT.Category
				   , MT.SubCategory
				   , MT.StarGrading
				   , MT.StatusText AS AccreditationStatus
				   , mt.Url
				   , mt.VerificationDate
				   , msi.MasterSupplierIdentificationID

 

		 from MasterSupplierIdentification msi
  inner join LinkMasterSupplierAccreditation la on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
  inner join MasterAccreditation ma on ma.MasterAccreditationID=la.MasterAccreditationID
  left join MDAccreditationBody mdb on mdb.AccreditationBodyID=ma.AccreditationBodyID
  left join LinkMasterSupplierAccreditationGrade lag on lag.MasterSupplierAccreditationID=ma.MasterAccreditationID
  left join LinkMasterSupplierAccreditationClass lac on lac.LinkMasterSupplierAccreditationGradeID=lag.LinkMasterSupplierAccreditationGradeID
  left join MDAccreditationGrade MAG on MAG.AccreditationGradeID=lag.AccreditationGradeID
  left join MDAccreditationClass MAC on MAC.AccreditationClassID=lac.AccreditationClassID
  left JOIN MasterCIDBGradingInformation L ON L.MasterAccreditationID = MA.MasterAccreditationID
  left join mdaccreditationstatus das on das.AccreditationStatusID = ma.StatusID
  left join MasterTGCSA mt on mt.MasterAccreditationID = ma.MasterAccreditationID
				  				 
				 where msi.MasterSupplierIdentificationID = @SupplierIdentificationID
				 --where msi.suppliernumber = @SupplierNumber
				 and 
				 ma.IsActive = 1
				 and ma.ExpiryDate >= getdate() 
				 AND MA.StatusID = 1

					 )



,createconcatfields as (select
distinct
				

				  --SELECT distinct
				   label
			     , MasterAccreditationID

                , [Created by]

                , [Edit by] 

                , AccreditationNumber

                , RegistrationDate

                , ExpiryDate

                , IsActive

                , EditDate

                , CreatedDate

				, IsVerified

				, StatusID

                , PotentiallyEmerging

                , coalesce(GRADECODE, '') as GRADECODE

				, coalesce(GRADEDESC, '') as GRADEDESC

				, coalesce(CLASSCODE, '') as CLASSCODE 	
							
				, coalesce(CLASSDESC, '') as CLASSDESC
				, CodeDescription

				, AccreditationName

                , GradingCode

                , [Code for class of work]

                , [Accreditation Status]

                , [Accreditation Code]
				
				, AccreditationBody

                , SupplierNumber 

				, mastersupplieridentificationid

                , LastVerificationDate_1

				,LastVerificationDate

				  , MASTERDESCRIPTION
				   , AssessmentDate
				   , Category
				   , SubCategory
				   , StarGrading
				   , AccreditationStatus
				   , Url
				   , VerificationDate
				     
			from label 
			
			)
			--select * from createconcatfields

			
,FINAL AS (
 select  
				  label
				 , MasterAccreditationID
                ,[Created by]

                , [Edit by] 

                , AccreditationNumber

                , RegistrationDate

				, AccreditationBody

                , ExpiryDate

                , IsActive

                , EditDate

                , CreatedDate

				, IsVerified

				, StatusID

                , PotentiallyEmerging

                , GRADECODE

				, GRADEDESC

				, CLASSCODE 	
					
				, CLASSDESC

				, CodeDescription

                , AccreditationName

                , GradingCode

                , [Code for class of work]

                , [Accreditation Status]

                , [Accreditation Code]

                , SupplierNumber

                , MasterSupplierIdentificationID

				,LastVerificationDate

				, MASTERDESCRIPTION,
                     gradingcode + CLASSCODE  AS Grading 
                   , AssessmentDate
				   , Category
				   , SubCategory
				   , StarGrading
				   , AccreditationStatus
				   , Url
				   , VerificationDate
 
from createconcatfields 


) 
--select * from final 


, concat as ( 
SELECT 
				 

				  label

				, [Created by]

				, [Edit by] 
				, MasterAccreditationID

				, AccreditationNumber

				, RegistrationDate

				, ExpiryDate

				, IsActive
				
				,  masterSupplierIdentificationID

				, EditDate

				, CreatedDate

				, IsVerified

				, StatusID

				, PotentiallyEmerging

				, GRADECODE

				, GRADEDESC

				, CLASSCODE 	
					
				, CLASSDESC

				, CodeDescription

				, AccreditationName

				, GradingCode

				, [Accreditation Status]

				, [Accreditation Code]

				, SupplierNumber

				, LastVerificationDate

				, AccreditationBody

				, MASTERDESCRIPTION

				, gradingcode + CLASSCODE AS Grading
		
 
						, (SELECT SUBSTRING((
						select distinct
						gradingcode + CLASSCODE + ';' + char(10) AS [text()] 
						from final p
														
																										
						FOR XML PATH(''))
						, 1, 8000)
						)
																					
													

	as grading2

   
						, (SELECT SUBSTRING((
						select distinct
						reverse(stuff(reverse(stuff(gradecode, 1, 1,  left(gradecode, 1))), 1, 1, '0')) + ';' + char(10) AS [text()] 
						from final p
														
																										
						FOR XML PATH(''))
						, 1, 8000)
						)
																				
																

						as grade



														
						,  (SELECT SUBSTRING((
						select distinct
						[Code for class of work] + ';' + char(10) AS [text()] 
						from final p
														
																										
						FOR XML PATH(''))
						, 1, 8000)
					)
																					
															

	as [Code for class of work]
                   , AssessmentDate
				   , Category
				   , SubCategory
				   , StarGrading
				   , AccreditationStatus
				   , Url
				   , VerificationDate

 from final

)



select distinct label,
				   coalesce(reverse(stuff(reverse(stuff([Code for class of work], 1, 1,  left([Code for class of work], 1))), 1, 1, '')) , [Code for class of work]) as [Code for class of work]

				,  coalesce(reverse(stuff(reverse(stuff(grade, 1, 1,  left(grade, 1))), 1, 1, '')) , grade) as grade

				, [Created by]

				, [Edit by] 
	   
				, MasterAccreditationID

				, AccreditationNumber

				, RegistrationDate

				, ExpiryDate

				, IsActive

				, EditDate

				, CreatedDate

				, IsVerified

				, StatusID

				, PotentiallyEmerging
				, grading2

				, coalesce(CodeDescription, '') as CodeDescription

				--, CLASSDESC

				, AccreditationName

				, [Accreditation Status]

				, [Accreditation Code]

				, coalesce(gradecode, '') as GradeCode

				, SupplierNumber

				, coalesce(isnull(LastVerificationDate, '') , '') as LastVerificationDate

				, AccreditationBody		
			
				, MASTERDESCRIPTION
				
				, AssessmentDate
				
				, Category
				
				, SubCategory
				
				, StarGrading
				
				, Url
				
				, VerificationDate
					
		from concat 
				
				order by masteraccreditationid desc,  label  desc

END



GO
