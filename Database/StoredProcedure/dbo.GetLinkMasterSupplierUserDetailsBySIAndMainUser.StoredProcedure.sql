USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierUserDetailsBySIAndMainUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierUserDetailsBySIAndMainUser]
(
	@MasterSupplierIdentificationID INT
)
AS
BEGIN
	SET NOCOUNT ON;

    SELECT TOP 1
		RU.UserID,
		RU.MasterSupplierIdentificationID,
		RU.RoleID,
		ISNULL(RU.[IsActive], 0) AS IsActive
	FROM
		LinkMasterSupplierUser RU WITH(NOLOCK)
		INNER JOIN [dbo].[UserRole] M WITH(NOLOCK)
			ON M.[RoleID] = RU.[RoleID] AND M.[EventCode] = 'ROLE_SUPPLIERASS_MAIN'
	WHERE
		MasterSupplierIdentificationID = @MasterSupplierIdentificationID;
END

GO
