USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkMasterContactType]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MasterContactType
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkMasterContactType]
(
    @MasterContactID INT
)
AS
    BEGIN
        SET NOCOUNT ON;

        DELETE FROM
            [dbo].[LinkMasterContactType]
        WHERE
            [MasterContactID] = @MasterContactID;
    END
GO
