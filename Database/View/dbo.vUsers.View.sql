USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vUsers]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vUsers]
AS
SELECT        u.UserID, u.UserIdentity, u.Password, u.LockoutEnabled, u.LoginRetry, u.LoginTime, u.IsActive, u.SuspendTime, u.SuspendCount, u.CreateDate, u.EditDate, u.IsAccountVerified, u.TermsConditionsId, 
                         u.FirstTimeIdentity, u.FraudMsgAcceptedDate, u.IsFraudMsgAccepted, lur.LinkUserRoleID, lur.UserID AS Expr1, lur.RoleID, ur.RoleID AS Expr2, ur.Name, ur.Description, ur.IsActive AS Expr3, ur.EventCode, 
                         ur.PasswordExpDay, ur.IsSupplierRole, ur.IsOoSRole, ls.UserID AS Expr4, ls.MasterSupplierIdentificationID, ls.RoleID AS Expr5, ls.IsActive AS Expr6, cd.ContactDetailsID, cd.UserID AS Expr7, 
                         cd.RequestContactID, cd.Email, cd.Name AS Expr8, cd.Surname, cd.TelephoneNumber, cd.CellphoneNumber, cd.FaxNumber, cd.TollFreeNumber, cd.WebsiteAddress, cd.CreatedUserID, cd.CreateDate AS Expr9, 
                         cd.EditUserID, cd.EditDate AS Expr10, cd.IDTypeID, cd.SAIDNumber, cd.ForeignIDNumber, cd.ForeignPassportNumber, cd.WorkPermit, cd.IsInternationalCellNo, id.IDTypeID AS Expr12, id.Name AS IDTypeName, 
                         id.Code, id.IsActive AS Expr14, id.EffectiveDate, SUBSTRING(cd.SAIDNumber, 1, 2) AS Yr, ul.TokenCreatedDateTime
FROM            dbo.[User] AS u LEFT OUTER JOIN
                         dbo.UserLogin AS ul ON u.UserID = ul.UserID LEFT OUTER JOIN
                         dbo.LinkUserRole AS lur ON lur.UserID = u.UserID LEFT OUTER JOIN
                         dbo.UserRole AS ur ON ur.RoleID = lur.RoleID LEFT OUTER JOIN
                         dbo.LinkMasterSupplierUser AS ls ON ls.UserID = u.UserID LEFT OUTER JOIN
                         dbo.ContactDetails AS cd ON cd.UserID = u.UserID LEFT OUTER JOIN
                         dbo.MDIDType AS id ON id.IDTypeID = cd.IDTypeID

GO
