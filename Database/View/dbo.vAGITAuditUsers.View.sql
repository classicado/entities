USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vAGITAuditUsers]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO







CREATE VIEW [dbo].[vAGITAuditUsers]
AS

-- 5.2 created users between x and y
select 
u.UserID
,u.CreateDate
,u.LoginTime
,cd.Name
,cd.Surname
,cd.Email
,cd.CellphoneNumber
,cd.SAIDNumber
,cd.ForeignIDNumber
,cd.ForeignPassportNumber
,cd.WorkPermit
,cd.IsInternationalCellNo
,(SELECT 'Roles: ' + SUBSTRING((
												select 
												'; ' + ur.Name AS [text()] 
												from LinkUserRole lur
												inner join UserRole ur on ur.RoleID=lur.RoleID
												--inner join MasterCommodityProvince mcp on mcp.ProvinceID=p.ProvinceID
												where 
													lur.UserID=u.UserID
																FOR XML PATH(''))
																, 3, 8000)
																)Roles
from [user] u
inner join ContactDetails cd on cd.UserID=u.UserID
--where u.CreateDate >= '2018-04-01'
--order by u.CreateDate


GO
