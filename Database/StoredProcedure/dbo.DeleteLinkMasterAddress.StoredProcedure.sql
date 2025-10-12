USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkMasterAddress]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified LinkMasterAddress
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkMasterAddress]
(
    @MasterAddressID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM LinkMasterAddress
    WHERE
        MasterAddressID = @MasterAddressID
        

END

GO
