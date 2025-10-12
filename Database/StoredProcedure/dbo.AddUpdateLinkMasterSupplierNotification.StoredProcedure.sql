USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierNotification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSubsetVerification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierNotification]
    @MasterSupplierIdentificationID INT
   ,@MasterNotificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT  INTO [dbo].[LinkMasterSupplierNotification]
            ([MasterSupplierIdentificationID]
            ,[MasterNotificationID])
    VALUES
            (@MasterSupplierIdentificationID
            ,@MasterNotificationID);
END
GO
