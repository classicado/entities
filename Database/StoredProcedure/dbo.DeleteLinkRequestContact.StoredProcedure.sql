USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkRequestContact]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified ContactDetails
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkRequestContact]
(
	@RequestContactID int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM LinkRequestContact
    WHERE RequestContactID = @RequestContactID

END

GO
