USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterContactUserDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkMasterContactUser
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterContactUserDetails]
    @MasterContactID int,
    @UserID int
    
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [MasterContactID],
        [UserID]       
	FROM
        [LinkMasterContactUser] WITH(NOLOCK)
	WHERE
		MasterContactID = @MasterContactID AND 
        UserID = @UserID
        
END

GO
