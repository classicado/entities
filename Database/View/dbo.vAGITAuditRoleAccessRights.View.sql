USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vAGITAuditRoleAccessRights]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO







CREATE VIEW [dbo].[vAGITAuditRoleAccessRights]
AS

select
	r.RoleID
	,r.Name RoleName
	,r.Description RoleDescription
	,sa.Name ActionName
	,sa.EventCode
	,sv.Name FunctionName
	,sv.Description FunctionDescription
from [userrole] r --on r.RoleID=lur.RoleID
inner join LinkRoleViewActions lvr on lvr.RoleID=r.RoleID
inner join LinkViewActions lva on lva.LinkViewActionID=lvr.LinkViewActionID
inner join SystemActions sa on sa.SystemActionID=lva.SystemActionID
inner join SystemViews sv on sv.SystemViewID=lva.SystemViewID
--order by r.RoleID, sa.Name, sa.EventCode


GO
