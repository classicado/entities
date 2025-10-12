USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierBBBEEDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterSupplierBBBEEDetails
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierBBBEEDetails]
(
    @MasterSupplierIdentificationID int,
    @MasterBBBEEDetailsID int    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS (SELECT 1 FROM [LinkMasterSupplierBBBEEDetails] WITH(NOLOCK) WHERE [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID AND [MasterBBBEEDetailsID] = @MasterBBBEEDetailsID)
BEGIN

INSERT INTO [dbo].[LinkMasterSupplierBBBEEDetails]
(
    [MasterSupplierIdentificationID],
    [MasterBBBEEDetailsID]
    
)
VALUES
(
    @MasterSupplierIdentificationID,
    @MasterBBBEEDetailsID   
)

END
END
GO
