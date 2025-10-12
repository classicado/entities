USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSystemNews]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified SystemNews
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSystemNews]
(
    @SystemNewsID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	DELETE FROM [dbo].[LinkSystemNewsRoles] WHERE SystemNewsID = @SystemNewsID
	
	DELETE FROM [dbo].[LinkSystemNotificationsSystemNews] WHERE SystemNewsID = @SystemNewsID

    DELETE FROM SystemNews WHERE SystemNewsID = @SystemNewsID        

END
GO
