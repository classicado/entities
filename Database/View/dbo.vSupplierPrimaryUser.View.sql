USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierPrimaryUser]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create view [dbo].[vSupplierPrimaryUser]
as
            --Load all primary user
            SELECT DISTINCT
            A.MasterSupplierIdentificationID as  SupplierIdentificationID,CD.Name,CD.Surname,CD.Email as EmailAddress,CD.UserID
            FROM [dbo].[MasterSupplierIdentification] A WITH (NOLOCK)
            INNER JOIN [dbo].[LinkMasterSupplierUser] LMSU  WITH(NOLOCK)
                ON LMSU.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
                AND ISNULL(LMSU.IsActive,1) = 1
            INNER JOIN [dbo].[UserRole] UR WITH(NOLOCK) ON UR.RoleID = LMSU.RoleID
            INNER JOIN [dbo].[User] U WITH(NOLOCK) ON U.UserID = LMSU.UserID
            INNER JOIN [dbo].[ContactDetails] CD WITH(NOLOCK) ON CD.UserID = U.UserID
            WHERE UR.EventCode = 'ROLE_SUPPLIERASS_MAIN'

GO
