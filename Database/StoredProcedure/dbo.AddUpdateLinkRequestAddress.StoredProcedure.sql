USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestAddress]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestAddress
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestAddress]
(
@RequestDetailID int,
@RequestAddressID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestAddress] WITH(NOLOCK) WHERE RequestDetailID = @RequestDetailID AND RequestAddressID = @RequestAddressID)
BEGIN

INSERT INTO [dbo].[LinkRequestAddress]
(
    [RequestDetailID],
    [RequestAddressID]
    
)
VALUES
(
    @RequestDetailID,
    @RequestAddressID
    
)

END
END

GO
