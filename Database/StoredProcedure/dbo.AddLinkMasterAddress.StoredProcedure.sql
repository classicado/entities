USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddLinkMasterAddress]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterAddress
-- =============================================
CREATE PROCEDURE [dbo].[AddLinkMasterAddress]
(
    @MasterAddressID int,
    @MasterDetailID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

INSERT INTO [dbo].[LinkMasterAddress]
(
    [MasterAddressID],
	[MasterDetailID]
)
VALUES
(
@MasterAddressID,
@MasterDetailID    
)

END

GO
