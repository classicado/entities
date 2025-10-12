USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkRequestContactType]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sithembiso Makhanya
-- Create date: 2017-05-03
-- Description:	Delete the specified Link Request Contact Type(s)
-- Usage:		EXEC [dbo].[DeleteLinkRequestContactType] 2
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkRequestContactType]
(
    @RequestContactID INT
)
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM [dbo].[LinkRequestContactType]
    WHERE
        [RequestContactID] = @RequestContactID;
END
GO
