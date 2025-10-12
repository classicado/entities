USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkMasterContactUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal	
-- Create date: 2016-11-24
-- Description:	Removes the master contact user from the supplier
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkMasterContactUser]
    @MasterContactID INT
   ,@UserID INT
AS
    BEGIN
        SET NOCOUNT ON;

        DELETE FROM
            [dbo].[LinkMasterContactUser]
        WHERE
            [MasterContactID] = @MasterContactID
            AND [UserID] = @UserID;
    END
GO
