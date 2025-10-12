USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MURGetUserRoleList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-04-22
-- Description:	Get a list of roles,,exclude Supplier roles and CSD batch processess
-- =============================================
CREATE PROCEDURE [dbo].[MURGetUserRoleList]
	-- Add the parameters for the stored procedure here
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SET NOCOUNT ON;

	SELECT
        RoleID,
        Name,
        [Description],
		[EventCode],
        IsActive,
		PasswordExpDay,
		IsSupplierRole,
		IsOoSRole   
	FROM
        UserRole WITH(NOLOCK)
	WHERE IsSupplierRole = 0 AND EventCode <> 'ROLE_CSD_BATCH'
END

GO
