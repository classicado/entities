USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierUserDetailsBySIAndMainUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierUserDetailsBySIAndMainUser]
(
	@RequestSupplierIdentificationID Int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    SELECT TOP 1
		RU.UserID,
		RU.RequestSupplierIdentificationID,
		RU.RoleID,
		RU.IsActive
	FROM
		LinkRequestSupplierUser RU WITH(NOLOCK)
		INNER JOIN [dbo].[UserRole] M  WITH(NOLOCK)
			ON M.[RoleID] = RU.[RoleID] AND M.[EventCode] = 'ROLE_SUPPLIERASS_MAIN'
	WHERE
		RequestSupplierIdentificationID = @RequestSupplierIdentificationID;
END

GO
