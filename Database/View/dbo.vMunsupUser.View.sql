USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vMunsupUser]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vMunsupUser]
AS

select distinct mdg.*, a.* from MDGovernmentType mdg
outer apply
	(
		select top 1 cd.Email, cd.CellphoneNumber from ContactDetails cd 
		inner join LinkOrganOfStateUser lo on lo.UserID=cd.UserID
		where lo.OrganOfStateID=mdg.GovernmentTypeID and lo.RoleID=6
	)a
where OoSIDNumber is not null and OoSIDNumber  <> ''''

--select * from UserRole




GO
