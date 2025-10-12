USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-29
-- Description:	Selects the details for the specified LinkMasterSupplierUser
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierUser]
	 @MasterSupplierIdentificationID INT = 0
	,@UserID INT = 0
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	       [UserID]
	      ,[MasterSupplierIdentificationID]
		  ,[RoleID]
		  ,ISNULL([IsActive], 0) AS IsActive
	FROM 
		[dbo].[LinkMasterSupplierUser] WITH(NOLOCK)
	WHERE
		[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
		AND [UserID] = @UserID
END

GO
