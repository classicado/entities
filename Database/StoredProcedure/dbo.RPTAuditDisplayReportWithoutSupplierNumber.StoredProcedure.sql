USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditDisplayReportWithoutSupplierNumber]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditDisplayReportWithoutSupplierNumber]
@loggedUser int

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
 --Get Data 
 
--D--eclare @loggedUser int =4
DECLARE @SupplierUserSupplierNameINT INT =
    (SELECT        CASE WHEN COUNT(msd.LegalName) = 0 THEN 0 ELSE 1 END AS LegalName
      FROM            LinkMasterSupplierUser lmsu WITH (NOLOCK) INNER JOIN
                                MasterSupplierIdentification msi WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = lmsu.MasterSupplierIdentificationID AND 
                                lmsu.UserID = @loggedUser AND lmsu.IsActive = 1 INNER JOIN
                                MasterSupplierDetail msd WITH (NOLOCK) ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID) 


DECLARE @SupplierUserSupplierName varchar(8000) =
    (SELECT      top 1  msd.LegalName
      FROM            LinkMasterSupplierUser lmsu WITH (NOLOCK) INNER JOIN
                                MasterSupplierIdentification msi WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = lmsu.MasterSupplierIdentificationID AND 
                                 lmsu.UserID = @loggedUser AND lmsu.IsActive = 1 INNER JOIN
                                MasterSupplierDetail msd WITH (NOLOCK) ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID) 
/*							  and a.UserID = @loggedUser)*/ DECLARE @OosUser INT =
    (SELECT        CASE WHEN COUNT(R.UserID) = 0 THEN 0 ELSE 1 END AS USERID
      FROM            UserRole c WITH (NOLOCK) INNER JOIN
                                LINKUSERROLE R ON C.RoleID = R.RoleID
      WHERE        c.EventCode IN ('ROLE_ORGANSOS_MAIN', 'ROLE_ORGANSOS_SECONDARY', 'ROLE_ORGANSOS_REPORTING') AND R.UserID = @loggedUser) 
/*select @OosUser, '@OosUser'*/ 

DECLARE @OosUserOrganOfState varchar(8000) =
    (SELECT DISTINCT TOP 1 b.Name AS OrganOfState
      FROM            [LinkOrganOfStateUser] a WITH (NOLOCK) INNER JOIN
                                MDGovernmentType b WITH (NOLOCK) ON a.OrganOfStateID = b.GovernmentTypeID INNER JOIN
                                UserRole c WITH (NOLOCK) ON c.EventCode IN ('ROLE_ORGANSOS_MAIN', 'ROLE_ORGANSOS_SECONDARY', 'ROLE_ORGANSOS_REPORTING')
      WHERE        UserID = @loggedUser) 
	  
	  DECLARE @OosUserOrganOfStateINT INT =
    (SELECT        CASE WHEN COUNT(b.Name) = 0 THEN 0 ELSE 1 END AS OrganOfState
      FROM            [LinkOrganOfStateUser] a WITH (NOLOCK) INNER JOIN
                                MDGovernmentType b WITH (NOLOCK) ON a.OrganOfStateID = b.GovernmentTypeID INNER JOIN
                                UserRole c WITH (NOLOCK) ON c.EventCode IN ('ROLE_ORGANSOS_MAIN', 'ROLE_ORGANSOS_SECONDARY', 'ROLE_ORGANSOS_REPORTING')
      WHERE        UserID = @loggedUser) 

	
	SELECT CASE   WHEN @OosUser = 1 THEN 'Yes' 
	when  @SupplierUserSupplierNameINT = 1 then 'Yes'
	when @OosUserOrganOfStateINT + @OosUser = 2 then 'Yes'
	when @loggedUser is null then 'Yes'
                              else 'No' END AS RunReport, 
                              CASE WHEN @OosUserOrganOfStateINT + @OosUser = 2 THEN @OosUserOrganOfState WHEN @SupplierUserSupplierNameINT  = 2 THEN @SupplierUserSupplierName
                               WHEN @OosUserOrganOfStateINT + @SupplierUserSupplierNameINT = 2 THEN @OosUserOrganOfState ELSE 'User not linked to OOS' END AS OrganOfState 
							 
                              

END
GO
