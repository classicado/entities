USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTOOSGetReportRequesterRole]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe
-- Create date: 
-- Description:	Compliance history report
-- =======================================================================
CREATE PROCEDURE [dbo].[RPTOOSGetReportRequesterRole]

    @SupplierNumber varchar(11)
AS
    BEGIN
		SET NOCOUNT ON;
			SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
--declare @SupplierNumber varchar(11) = 'MAAA0000442'
DECLARE @MastersupplieridentificationID INT = (SELECT  MasterSupplierIdentificationID 
												 FROM MasterSupplierIdentification 
												WHERE SupplierNumber = @SupplierNumber)
												--select @MastersupplieridentificationID


declare @loggedUser varchar(25)
Declare @SupplierType  varchar(100) 
select @SupplierType = 
	name from MDSupplierClassification c inner join MasterSupplierDetail mc on c.SupplierClassificationID = mc.SupplierClassificationID
	inner join MasterSupplierDetail msd on msd.GovernmentTypeID = mc.GovernmentTypeID
	inner join ( select MasterSupplierIdentificationid from MasterSupplierIdentification where SupplierNumber = @SupplierNumber) msi on msi.MasterSupplierIdentificationID = mc.MasterSupplierIdentificationID
	--select @SupplierType, @SupplierNumber
			
		;WITH CTE AS(
		
			SELECT   DISTINCT d.Name + d.Surname AS OrganOfStateUser
					,d.Email
					, msd.SupplierClassificationID
					, msd.LegalName
				    , c.Description as [Role]
					,(SELECT max(CONVERT(VARCHAR, g.TokenExpireDateTime, 113)) 
					  FROM [UserLogin] g 
					WHERE g.UserID = f.UserID)  AS LastLoggedIn
					,a.name AS OrganOfState
					,b.UserID as [Internal User Identifier]
					,convert(varchar,e.CreateDate,113) as [User Creation Date]
					,  case c.Description 
					when 'Default Oos user role to add / edit Oos suppliers' then 'User not linked to OOS'
					when 'General support on OoS user details' then 'User not linked to OOS'
					when 'OoS maintain temporary supplier' then 'User not linked to OOS'
					when 'Organs of state reporting user for all organs of state. Not to be assigned to organs of state' then 'User not linked to OOS'
					when 'Organs of state system access' then 'User not linked to OOS'
					else a.name end as UserRole 
					, @SupplierType as SupplierType
			  FROM  [dbo].[MDGovernmentType] a
		INNER JOIN  [LinkOrganOfStateUser] b ON b.OrganOfStateID = a.[GovernmentTypeID]
		INNER JOIN  UserRole c ON c.RoleID = b.RoleID and c.IsOoSRole = 1
		INNER JOIN  [dbo].[ContactDetails] d ON d.UserID = b.UserID
		INNER JOIN  [User] e ON e.UserID = d.UserID
		INNER JOIN  [UserLogin] f on f.UserID = e.UserID
		left join LinkMasterContactUser lmc on lmc.UserID = e.UserID	
		left join MasterSupplierDetail msd on msd.GovernmentTypeID = a.GovernmentTypeID
		
		


	UNION
		   SELECT 
		             DISTINCT  d.Name + d.Surname AS OrganOfStateUser
					,d.Email
					, msd.SupplierClassificationID
					, msd.LegalName
					, c.Description as [Role]
					,NULL  AS LastLoggedIn
					,a.name AS OrganOfState
					,b.UserID as [Internal User Identifier]
					,convert(varchar,e.CreateDate,113) as [User Creation Date]
					,  case c.Description 
					when 'Default Oos user role to add / edit Oos suppliers' then 'User not linked to OOS'
					when 'General support on OoS user details' then 'User not linked to OOS'
					when 'OoS maintain temporary supplier' then 'User not linked to OOS'
					when 'Organs of state reporting user for all organs of state. Not to be assigned to organs of state' then 'User not linked to OOS'
					when 'Organs of state system access' then 'User not linked to OOS'
					else a.name end as UserRole 
					 
					, @SupplierType as SupplierType
	from [ContactDetails] d
		INNER JOIN  [LinkOrganOfStateUser] b ON b.UserID = d.userid 
		AND b.UserID NOT IN (SELECT USERID FROM [UserLogin])
		INNER JOIN  UserRole c ON c.RoleID = b.RoleID and c.IsOoSRole = 1
		INNER JOIN  [dbo].[MDGovernmentType] a ON a.GovernmentTypeID = b.OrganOfStateID
		INNER JOIN  [User] e ON e.UserID = d.CreatedUserID
		inner join LinkMasterContactUser lmc on lmc.UserID = e.UserID	
		left join MasterSupplierDetail msd on msd.GovernmentTypeID = a.GovernmentTypeID
		  --ORDER BY  LastLoggedIn desc,OrganOfState
		
union

			-- Get Supplier Identification ID --
			 SELECT   DISTINCT  d.Name + d.Surname AS OrganOfStateUser
					,d.Email
					, msd.SupplierClassificationID
					, msd.LegalName		
				, c.Description as [Role]
					,(SELECT max(CONVERT(VARCHAR, g.TokenExpireDateTime, 113)) 
						FROM [UserLogin] g 
					   WHERE g.UserID = f.UserID)  AS LastLoggedIn
					,a.name AS OrganOfState
					,b.UserID as [Internal User Identifier]
					,convert(varchar,e.CreateDate,113) as [User Creation Date]
					,  case c.Description 
					when 'Default Oos user role to add / edit Oos suppliers' then 'User not linked to OOS'
					when 'General support on OoS user details' then 'User not linked to OOS'
					when 'OoS maintain temporary supplier' then 'User not linked to OOS'
					when 'Organs of state reporting user for all organs of state. Not to be assigned to organs of state' then 'User not linked to OOS'
					when 'Organs of state system access' then 'User not linked to OOS'
					else a.name end as UserRole 
					 
					, @SupplierType as SupplierType
			  FROM  [dbo].[MDGovernmentType] a
		INNER JOIN  [LinkOrganOfStateUser] b ON b.OrganOfStateID = a.[GovernmentTypeID]
			  -- AND  b.OrganOfStateID = @organOfState
		INNER JOIN  UserRole c ON c.RoleID = b.RoleID and c.IsOoSRole = 1
		INNER JOIN  [dbo].[ContactDetails] d ON d.UserID = b.UserID
		INNER JOIN  [User] e ON e.UserID = d.UserID
		INNER JOIN  [UserLogin] f on f.UserID = e.UserID
		inner join LinkMasterContactUser lmc on lmc.UserID = e.UserID	
		left join MasterSupplierDetail msd on msd.GovernmentTypeID = a.GovernmentTypeID
		
	UNION
		   SELECT 
		             DISTINCT   d.Name + d.Surname AS OrganOfStateUser
					,d.Email
					, msd.SupplierClassificationID
					, msd.LegalName
					, c.Description as [Role]
					,NULL  AS LastLoggedIn
					,a.name AS OrganOfState
					,b.UserID as [Internal User Identifier]
					,convert(varchar,e.CreateDate,113) as [User Creation Date]
					,  case c.Description 
					when 'Default Oos user role to add / edit Oos suppliers' then 'User not linked to OOS'
					when 'General support on OoS user details' then 'User not linked to OOS'
					when 'OoS maintain temporary supplier' then 'User not linked to OOS'
					when 'Organs of state reporting user for all organs of state. Not to be assigned to organs of state' then 'User not linked to OOS'
					when 'Organs of state system access' then 'User not linked to OOS'
					else a.name end as UserRole 
					 
					, @SupplierType as SupplierType
	from [ContactDetails] d
		INNER JOIN  [LinkOrganOfStateUser] b ON b.UserID = d.userid AND b.UserID NOT IN (SELECT USERID FROM [UserLogin])
		INNER JOIN  UserRole c ON c.RoleID = b.RoleID and c.IsOoSRole = 1
		INNER JOIN  [dbo].[MDGovernmentType] a ON a.GovernmentTypeID = b.OrganOfStateID
		--AND  b.OrganOfStateID = @organOfState
		INNER JOIN  [User] e ON e.UserID = d.UserID
		inner join LinkMasterContactUser lmc on lmc.UserID = e.UserID	
		left join MasterSupplierDetail msd on msd.GovernmentTypeID = a.GovernmentTypeID
		
		)

		SELECT top 1 * FROM CTE OUTER APPLY (select top 1 suppliernumber, MastersupplieridentificationID from mastersupplieridentification
		where SupplierNumber = @SupplierNumber) x
		
		 order by cast(cte.LastLoggedIn as date) desc

end

GO
