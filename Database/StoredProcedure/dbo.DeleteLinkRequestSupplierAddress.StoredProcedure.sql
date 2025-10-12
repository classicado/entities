USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkRequestSupplierAddress]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JOHAN KOSTER - TEMP
-- Create date:
-- Description:	Delete the specified address request supplier link
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkRequestSupplierAddress]
(
	@RequestAddressID int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM LinkRequestSupplierAddress
    WHERE RequestAddressID = @RequestAddressID

END

GO
