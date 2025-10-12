USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vUserDuplicateSAID]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO








CREATE VIEW [dbo].[vUserDuplicateSAID]
AS
SELECT u.[UserID]
			  ,u.[UserIdentity]
			  ,u.[LockoutEnabled]
			  ,u.[LoginRetry]
			  ,u.[LoginTime]
			  ,u.[IsActive]
			  ,u.[SuspendTime]
			  ,u.[SuspendCount]
			  ,u.[CreateDate]
			  ,u.[EditDate]
			  ,u.[IsAccountVerified]
			  ,u.[FraudMsgAcceptedDate]
			  ,u.[IsFraudMsgAccepted]
			  ,u.[IsProcessRegAccepted]
			  ,cd.[Email]
			  ,cd.[Name]
			  ,cd.[Surname]
			  ,cd.[TelephoneNumber]
			  ,cd.[CellphoneNumber]
			  ,cd.[FaxNumber]
			  ,cd.[TollFreeNumber]
			  ,cd.[WebsiteAddress]
			  ,i.Name [UserIDType]
			  ,cd.[SAIDNumber]
			  ,cd.[ForeignIDNumber]
			  ,cd.[ForeignPassportNumber]
			  ,cd.[WorkPermit]
			  ,cd.[IsInternationalCellNo]
			,(
			SELECT SUBSTRING((
								select '; ' + ur.Name AS [text()] 
								from LinkUserRole lur 
								inner join UserRole ur on ur.RoleID=lur.RoleID
								where lur.UserID=u.UserID
												FOR XML PATH('')) , 3, 8000)
			) UserRoles
			,(
			SELECT SUBSTRING((
								select '; ' + msi.SupplierNumber AS [text()] 
								from LinkMasterSupplierUser lus 
								INNER JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID=LUS.MasterSupplierIdentificationID
								where lus.UserID=U.UserID
												FOR XML PATH('')) , 3, 8000)
			) UserSuppliers
			,(
			SELECT SUBSTRING((
								select '; ' + g.Name AS [text()] 
								from LinkOrganOfStateUser lo 
								INNER JOIN MDGovernmentType g on g.GovernmentTypeID=lo.OrganOfStateID
								where lo.UserID=U.UserID
												FOR XML PATH('')) , 3, 8000)
			) UserOoS
			from ContactDetails cd
			inner join [user] u on u.UserID=cd.UserID
			 left join MDIDType i on i.IDTypeID= cd.IDTypeID
			where cd.SAIDNumber in
			(
				select 
					cd1.SAIDNumber [Value]
					--,'SAID' Item
					--, count(cd.SAIDNumber) [Count]
					from [user] u1
				inner join ContactDetails cd1 on cd1.UserID=u1.UserID
				where cd1.IDTypeID=1 
					and cd1.SAIDNumber <>''
					and cd1.SAIDNumber is not null
					and cd1.SAIDNumber <>'000000000000'
				group by cd1.SAIDNumber
				having count(*)>1
				--order by cd1.SAIDNumber
			)


GO
