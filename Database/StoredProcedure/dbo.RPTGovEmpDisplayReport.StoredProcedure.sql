USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGovEmpDisplayReport]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Should the report be displayed for this user
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTGovEmpDisplayReport]
@loggedUser INT

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

	DECLARE		@MYloggedUser int = @loggedUser
-- Get Data --
-- Get Data --
IF  EXISTS (SELECT 1 
						      FROM dbo.UserRole  c  WITH (NOLOCK) 
							  inner join dbo.LinkUserRole lur on lur.RoleID = c.RoleID
							  and c.EventCode in ('ROLE_ORGANSOS_ETHICS_REPORTING','ROLE_ORGANSOS_REPORTING')
							  and lur.UserID = @MYloggedUser)
BEGIN
DECLARE @OosUser INT = (SELECT DISTINCT 1 
						      FROM dbo.UserRole  c  WITH (NOLOCK) 
							  inner join dbo.LinkUserRole lur on lur.RoleID = c.RoleID
							  and c.EventCode in ('ROLE_ORGANSOS_ETHICS_REPORTING','ROLE_ORGANSOS_REPORTING')
							  and lur.UserID = @MYloggedUser)
END

IF  EXISTS (SELECT 1 AS USERID 
								  FROM dbo.UserRole  c  WITH (NOLOCK) 
								  inner join dbo.LinkUserRole lur on lur.RoleID = c.RoleID
								  and c.EventCode ='ROLE_ORGANSOS_REPORTING'
								  and lur.UserID = @MYloggedUser)
BEGIN
DECLARE @OosSuperUser INT  =  (SELECT DISTINCT 1 AS USERID 
								  FROM dbo.UserRole  c  WITH (NOLOCK) 
								  inner join dbo.LinkUserRole lur on lur.RoleID = c.RoleID
								  and c.EventCode ='ROLE_ORGANSOS_REPORTING'
								  and lur.UserID = @MYloggedUser)
END

IF  EXISTS (SELECT b.Name as Department 
										       FROM dbo.[LinkOrganOfStateUser] a  WITH (NOLOCK) 
											  inner join dbo.MDGovernmentType b   WITH (NOLOCK) 
											  on a.OrganOfStateID = b.GovernmentTypeID
											  INNER JOIN UserRole  c  WITH (NOLOCK) 
											  on c.EventCode in ('ROLE_ORGANSOS_ETHICS_REPORTING','ROLE_ORGANSOS_REPORTING')
							                  WHERE UserID = @MYloggedUser
											   )
BEGIN
DECLARE @OosUserDepartment varchar(8000) = (SELECT distinct TOP 1 b.Name as Department 
										       FROM dbo.[LinkOrganOfStateUser] a  WITH (NOLOCK) 
											  inner join dbo.MDGovernmentType b   WITH (NOLOCK) 
											  on a.OrganOfStateID = b.GovernmentTypeID
											  INNER JOIN UserRole  c  WITH (NOLOCK) 
											  on c.EventCode in ('ROLE_ORGANSOS_ETHICS_REPORTING','ROLE_ORGANSOS_REPORTING')
							                  WHERE UserID = @MYloggedUser
											   )
END 

IF  EXISTS (SELECT  b.Name AS Department 
										       FROM dbo.[LinkOrganOfStateUser] a  WITH (NOLOCK) 
											   inner join dbo.MDGovernmentType b   WITH (NOLOCK) 
											   on a.OrganOfStateID = b.GovernmentTypeID
											    INNER JOIN UserRole  c  WITH (NOLOCK) 
											   on c.EventCode in ('ROLE_ORGANSOS_ETHICS_REPORTING','ROLE_ORGANSOS_REPORTING')
							                   WHERE UserID = @MYloggedUser
											   )
BEGIN
DECLARE @OosUserDepartmentINT INT = (SELECT DISTINCT 1 AS Department 
										       FROM dbo.[LinkOrganOfStateUser] a  WITH (NOLOCK) 
											   inner join dbo.MDGovernmentType b   WITH (NOLOCK) 
											   on a.OrganOfStateID = b.GovernmentTypeID
											    INNER JOIN UserRole  c  WITH (NOLOCK) 
											   on c.EventCode in ('ROLE_ORGANSOS_ETHICS_REPORTING','ROLE_ORGANSOS_REPORTING')
							                   WHERE UserID = @MYloggedUser
											   )
		
END
	
--SHOULD OR SHOULD WE NOT SHOW REPORT
SELECT CASE WHEN  @OosUser = 1 THEN 'Yes' ELSE 'No' 
			END AS RunReport,
	CASE WHEN @OosUserDepartmentINT + @OosUser = 2 THEN  @OosUserDepartment
		 ELSE 'NoSupplierOrDepartment'  END AS Department
		 ,CASE WHEN  @OosSuperUser = 1 THEN 'Yes' ELSE 'No' 
			END AS SuperUser

END
GO
