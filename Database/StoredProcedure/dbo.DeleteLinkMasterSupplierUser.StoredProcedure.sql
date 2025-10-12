USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkMasterSupplierUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal	
-- Create date: 2016-11-24
-- Description:	Removes link master supplier user
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkMasterSupplierUser]
    @UserID INT
   ,@MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;
	
    DELETE FROM
        [dbo].[LinkMasterSupplierUser]
    WHERE
        [UserID] = @UserID
        AND [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
END
GO
