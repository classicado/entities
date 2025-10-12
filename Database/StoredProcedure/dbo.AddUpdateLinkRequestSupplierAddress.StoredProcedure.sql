USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierAddress]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierAddress
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierAddress]
(
@RequestSupplierIdentificationID int,
@RequestAddressID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestSupplierAddress] WITH(NOLOCK) WHERE RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND RequestAddressID = @RequestAddressID)
BEGIN

INSERT INTO [dbo].[LinkRequestSupplierAddress]
(
    [RequestSupplierIdentificationID],
    [RequestAddressID]
    
)
VALUES
(
    @RequestSupplierIdentificationID,
    @RequestAddressID
    
)

END
END

GO
