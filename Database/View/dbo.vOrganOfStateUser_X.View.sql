USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOrganOfStateUser_X]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO











-- =============================================
-- Author:		Mbofholowo Siala
-- Create date: 2025-01-07
-- Description:	View of OrganOfState
-- =============================================
--select * from [vOrganOfStateUser] order by 3
CREATE VIEW [dbo].[vOrganOfStateUser_X]
AS 

		SELECT a.GovernmentTypeID,a.Code, a.Name as OrganOfState,a.IsActive as IsActiveOrganOfState,b.OrganOfStateID	
			,b.RoleID,c.ContactDetailsID,c.Name,c.Surname,Email,TelephoneNumber,CellphoneNumber	
			,c.CreateDate	as ContactCreateDate, us.Name as [OrganOfStateRole]
			,u.IsActive,u.IsAccountVerified,u.UserID
			,u.CreateDate
			,u.LoginTime
			,wg.GroupName
			,case 
					when sc.SupplierClassificationID = 5 then sc.Name
					when ssc.Name like '%Municipalit%' then 'Municipal'
					when ssc.Name like '%Provincial%' then 'Provincial'
					when ssc.Name like '%National%' then 'National'
					end [Organ of State Type]
					,ssc.Name [SupplierSubType],sc.Name [SupplierType]

		FROM MDGovernmentType A 
		INNER JOIN LinkOrganOfStateUser B ON A.GovernmentTypeID = B.OrganOfStateID
		INNER JOIN ContactDetails C ON C.UserID = B.UserID
		inner join LinkUserRole lur on lur.UserID=b.UserID
		INNER JOIN UserRole us on us.RoleID = lur.RoleID
		inner join [user] u on u.UserID= c.UserID
		inner join LinkIndicator li on li.GovernmentTypeID=a.GovernmentTypeID
		inner join MDSupplierSubClassification ssc on ssc.SupplierSubClassificationID=li.SupplierSubClassificationID
		inner join MDSupplierClassification sc on sc.SupplierClassificationID=li.SupplierClassificationID
		left  join LinkOrganOfStateRoleWorkflowGroup lwg on lwg.UserId = lur.UserID
		left join WorkflowGroup wg on wg.WorkflowGroupId = lwg.WorkflowGroupId



GO
