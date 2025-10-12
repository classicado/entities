USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterAddressDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkMasterAddress
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterAddressDetails]
(
    @MasterAddressID int,
    @MasterDetailID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [MasterAddressID],
        [MasterDetailID]        
	FROM
        [LinkMasterAddress] WITH(NOLOCK)
	WHERE
		MasterAddressID = @MasterAddressID AND 
        MasterDetailID = @MasterDetailID
        
END

GO
