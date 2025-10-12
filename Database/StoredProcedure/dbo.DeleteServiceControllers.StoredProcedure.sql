USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteServiceControllers]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified ServiceControllers
-- =============================================
CREATE PROCEDURE [dbo].[DeleteServiceControllers]
(
	@ServiceControllerID int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM ServiceControllers
    WHERE ServiceControllerID = @ServiceControllerID

END

GO
