USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAuthorisationUsers]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

--=============================================
-- Author:		Abram Mmako
-- Description:	Get Authorisation Users list
-- =============================================

CREATE PROCEDURE [dbo].[GetAuthorisationUsers]
AS
BEGIN
	SET NOCOUNT ON;

		 select mc.Name, mc.Surname, mc.Email
		 from UserRole u
		 inner join LinkUserRole l on u.RoleID = l.RoleID
		 inner join ContactDetails mc on l.UserID = mc.UserID
		 where u.EventCode = 'RESTRICTION_AUTHORISER'

END
GO
