USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditDisplayReport]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditDisplayReport]

@SupplierNumber varchar (11),
@loggedUser INT

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


-- Get Data --
declare @SupplierUser INT = (Select CASE WHEN COUNT(lmsu.UserID) = 0 THEN 0 ELSE 1 END AS USERID
							from LinkMasterSupplierUser lmsu  WITH (NOLOCK) 
							inner join MasterSupplierIdentification msi  WITH (NOLOCK) 
							on msi.MasterSupplierIdentificationID = lmsu.MasterSupplierIdentificationID
							and lmsu.IsActive = 1
							and msi.SupplierNumber = @SupplierNumber
							and lmsu.UserID = @loggedUser
							)
--select @SupplierUser, '@SupplierUser'

declare @SupplierUserSupplierNameINT INT = (Select  CASE WHEN COUNT(msd.LegalName)=  0 THEN 0 ELSE 1 END AS LegalName
							from LinkMasterSupplierUser lmsu  WITH (NOLOCK) 
							inner join MasterSupplierIdentification msi  WITH (NOLOCK) 
							on msi.MasterSupplierIdentificationID = lmsu.MasterSupplierIdentificationID
							and msi.SupplierNumber = @SupplierNumber
							and lmsu.UserID = @loggedUser
							and lmsu.IsActive = 1
							inner join MasterSupplierDetail msd  WITH (NOLOCK) 
							on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
							)
declare @SupplierUserSupplierName varchar(8000) = (Select  msd.LegalName
							from LinkMasterSupplierUser lmsu  WITH (NOLOCK) 
							inner join MasterSupplierIdentification msi  WITH (NOLOCK) 
							on msi.MasterSupplierIdentificationID = lmsu.MasterSupplierIdentificationID
							and msi.SupplierNumber = @SupplierNumber
							and lmsu.UserID = @loggedUser
							and lmsu.IsActive = 1
							inner join MasterSupplierDetail msd  WITH (NOLOCK) 
							on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
							)

	

	declare @SupplierType varchar(8000) = (select  top 1
	name from MDSupplierClassification c inner join MasterSupplierDetail mc on c.SupplierClassificationID = mc.SupplierClassificationID
	inner join MasterSupplierDetail msd on msd.GovernmentTypeID = mc.GovernmentTypeID
	inner join ( select MasterSupplierIdentificationid from MasterSupplierIdentification where SupplierNumber = @SupplierNumber) msi on msi.MasterSupplierIdentificationID = mc.MasterSupplierIdentificationID
	)

DECLARE @OosUser INT  =  (SELECT CASE WHEN COUNT(a.UserID) = 0 THEN 0 ELSE 1 END AS USERID 
						    FROM [LinkOrganOfStateUser]a  WITH (NOLOCK) 
					   INNER JOIN UserRole  c  WITH (NOLOCK) 
							   ON a.RoleID = c.RoleID
							  and c.EventCode in ('ROLE_ORGANSOS_MAIN','ROLE_ORGANSOS_SECONDARY')
							  and a.UserID = @loggedUser)

--select @OosUser, '@OosUser'
DECLARE @OosUserOrganOfState varchar(8000) =  (SELECT distinct TOP 1 b.Name as OrganOfState 
										       FROM [LinkOrganOfStateUser] a  WITH (NOLOCK) 
											  inner join MDGovernmentType b   WITH (NOLOCK) 
											  on a.OrganOfStateID = b.GovernmentTypeID
											  INNER JOIN UserRole  c  WITH (NOLOCK) 
											  on c.EventCode in ('ROLE_ORGANSOS_MAIN','ROLE_ORGANSOS_SECONDARY')
							                  WHERE UserID = @loggedUser
											   )

DECLARE @OosUserOrganOfStateINT INT =  (SELECT  CASE WHEN COUNT(b.Name)=  0 THEN 0 ELSE 1 END AS OrganOfState 
										       FROM [LinkOrganOfStateUser] a  WITH (NOLOCK) 
											   inner join MDGovernmentType b   WITH (NOLOCK) 
											   on a.OrganOfStateID = b.GovernmentTypeID
											    INNER JOIN UserRole  c  WITH (NOLOCK) 
											   on c.EventCode in ('ROLE_ORGANSOS_MAIN','ROLE_ORGANSOS_SECONDARY')
							                   WHERE UserID = @loggedUser
											   )
--select @OosUserOrganOfStateINT,'@OosUserOrganOfStateINT',@OosUserOrganOfState, '@OosUserOrganOfState'	


declare @DuplicateSupplier int = 0

	
--SHOULD OR SHOULD WE NOT SHOW REPORT
SELECT CASE WHEN  @SupplierUser = 1 THEN 'Yes' 
			WHEN  @OosUser = 1 THEN 'Yes' 
			WHEN  @SupplierUser + @OosUser = 0  THEN 'No' 
			END AS RunReport,
	CASE WHEN @OosUserOrganOfStateINT + @OosUser = 2 THEN  @OosUserOrganOfState
		 WHEN @SupplierUserSupplierNameINT + @SupplierUser = 2 THEN  @SupplierUserSupplierName
		 WHEN @OosUserOrganOfStateINT + @SupplierUserSupplierNameINT = 2 THEN  @OosUserOrganOfState
		 ELSE 'NoSupplierOrOrganOfState'  END AS OrganOfState,
	CASE WHEN @DuplicateSupplier > 0 THEN 'Yes' else 'No' END  AS DuplicateSupplier,
	
	@SupplierType as SupplierType
END
GO
