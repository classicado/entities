USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkSystemNewsRolesAll]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkSystemNewsRolesAll]
(
	@SystemNewsID int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM LinkSystemNewsRoles WHERE SystemNewsID = @SystemNewsID
END

GO
