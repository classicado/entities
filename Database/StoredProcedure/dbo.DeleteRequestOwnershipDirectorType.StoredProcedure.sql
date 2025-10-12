USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestOwnershipDirectorType]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odnedaal
-- Create date: 2015-05-08
-- Description:	Delete the specified Request and sub requests
-- Usage:		EXEC [dbo].[DeleteRequest] 2
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestOwnershipDirectorType]
    @RequestOwnershipID INT
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM [dbo].[RequestOwnershipDirectorType]
    WHERE
        [RequestOwnershipID] = @RequestOwnershipID;
END
GO
