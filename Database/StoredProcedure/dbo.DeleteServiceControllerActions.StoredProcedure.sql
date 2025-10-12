USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteServiceControllerActions]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified ServiceControllerActions
-- =============================================
CREATE PROCEDURE [dbo].[DeleteServiceControllerActions]
(
	@ServiceControllerActionID int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM ServiceControllerActions
    WHERE ServiceControllerActionID = @ServiceControllerActionID

END

GO
