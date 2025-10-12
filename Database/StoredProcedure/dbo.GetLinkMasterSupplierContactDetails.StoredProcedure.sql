USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierContactDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkMasterSupplierContact
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierContactDetails]
    @MasterContactID int,
    @MasterSupplierID int
    
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [MasterContactID],
        [MasterSupplierID]        
	FROM
        [LinkMasterSupplierContact] WITH(NOLOCK)
	WHERE
		MasterContactID = @MasterContactID AND 
        MasterSupplierID = @MasterSupplierID
        
END

GO
