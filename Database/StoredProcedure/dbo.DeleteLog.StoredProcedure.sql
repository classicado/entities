USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLog]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified Log
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLog]
(
	@LogId int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM Log
    WHERE LogId = @LogId

END

GO
