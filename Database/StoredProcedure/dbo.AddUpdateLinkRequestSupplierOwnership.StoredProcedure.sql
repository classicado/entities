USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierOwnership]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierOwnership
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierOwnership]
(
@RequestOwnershipID int,
@RequestSupplierIdentificationID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestSupplierOwnership] WITH(NOLOCK) WHERE RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND RequestOwnershipID = @RequestOwnershipID)
BEGIN

INSERT INTO [dbo].[LinkRequestSupplierOwnership]
(
    [RequestOwnershipID],
    [RequestSupplierIdentificationID]
    
)
VALUES
(
    @RequestOwnershipID,
    @RequestSupplierIdentificationID
    
)

END
END

GO
