USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierContact]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierContact
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierContact]
(
@RequestContactID int,
@RequestSupplierIdentificationID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestSupplierContact] WITH(NOLOCK) WHERE RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND RequestContactID = @RequestContactID)
BEGIN

INSERT INTO [dbo].[LinkRequestSupplierContact]
(
    [RequestContactID],
    [RequestSupplierIdentificationID]
    
)
VALUES
(
    @RequestContactID,
    @RequestSupplierIdentificationID
    
)

END
END

GO
