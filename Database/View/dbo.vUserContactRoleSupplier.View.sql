USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vUserContactRoleSupplier]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO









CREATE VIEW [dbo].[vUserContactRoleSupplier]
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
	  ,ur.Name [Role]
	  ,mdg.Name [Organ of State]
	  ,msi.IsActive [SupplierActive]
	  ,msi.SupplierNumber 
	  ,msd.LegalName
	  ,msd.TradingName
	  ,msd.SACompanyNumber
	  ,msd.SAIDNumber [SupplierSAIDNumber]
	  ,msd.SATrustRegistrationNumber
	  ,msd.ForeignCompanyRegistrationNumber
	  ,msd.ForeignIDNumber SupplierForeignIDNumber
	  ,msd.ForeignPassportNumber SupplierPassportNumber
	  ,msd.ForeignTrustRegistrationNumber
	  ,msd.OoSIDNumber
	 --  ,(
		--SELECT SUBSTRING((
		--					select '; ' + ur.Name AS [text()] 
		--					from LinkUserRole lur 
		--					inner join UserRole ur on ur.RoleID=lur.RoleID
		--					where lur.UserID=u.UserID
		--									FOR XML PATH('')) , 3, 8000)
		--) UserRoles
		--,(
		--SELECT SUBSTRING((
		--					select '; ' + msi.SupplierNumber AS [text()] 
		--					from LinkMasterSupplierUser lus 
		--					INNER JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID=LUS.MasterSupplierIdentificationID
		--					where lus.UserID=U.UserID
		--									FOR XML PATH('')) , 3, 8000)
		--) UserSuppliers
  FROM [User] u
	LEFT JOIN ContactDetails cd on CD.UserID=u.UserID
	left join MDIDType i on i.IDTypeID=cd.IDTypeID
	left join LinkUserRole lur on lur.UserID=u.UserID
	left join UserRole ur on ur.RoleID=lur.RoleID
	left join LinkOrganOfStateUser lo on lo.UserID=u.UserID --and lo.RoleID=lur.RoleID
	left join MDGovernmentType mdg on mdg.GovernmentTypeID=lo.OrganOfStateID
	left join LinkMasterSupplierUser lu on lu.UserID=u.UserID
	left join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=lu.MasterSupplierIdentificationID
	left join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
	where cd.email not like '%csd%@treasury%'


GO
