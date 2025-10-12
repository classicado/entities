USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierUserListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-29
-- Description:		Selects a list of all LinkMasterSupplierUser for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierUserListSearch]
	 @SearchValue VARCHAR(500)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	       [UserID]
	      ,[MasterSupplierIdentificationID]
		  ,[RoleID]
		  ,ISNULL([IsActive], 0) AS IsActive
	FROM [dbo].[LinkMasterSupplierUser] WITH(NOLOCK)
	WHERE
        (([MasterSupplierIdentificationID] LIKE '%' + @SearchValue + '%') OR
		([UserID] LIKE '%' + @SearchValue + '%'))
    ORDER BY
        [MasterSupplierIdentificationID];
END

GO
