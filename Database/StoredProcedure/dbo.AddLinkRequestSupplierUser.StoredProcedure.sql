USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddLinkRequestSupplierUser]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-15
-- Description:	Add Link Request Supplier User Linking Data
-- =============================================
CREATE PROCEDURE [dbo].[AddLinkRequestSupplierUser]
    @UserID INT
   ,@RequestSupplierIdentificationID INT
   ,@RoleID INT
   ,@IsActive BIT
AS
    BEGIN
        SET NOCOUNT ON;

        IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkRequestSupplierUser] WITH(NOLOCK) WHERE [UserID] = @UserID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID)
            INSERT INTO LinkRequestSupplierUser
                    ([UserID]
                    ,[RequestSupplierIdentificationID]
                    ,[RoleID])
            VALUES
                    (@UserID
                    ,@RequestSupplierIdentificationID
                    ,@RoleID);
    END

GO
