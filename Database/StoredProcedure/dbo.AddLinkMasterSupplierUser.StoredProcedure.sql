USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddLinkMasterSupplierUser]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-29
-- Description:		Inserts or updates a LinkMasterSupplierUser
-- =============================================
CREATE PROCEDURE [dbo].[AddLinkMasterSupplierUser]
    @UserID INT
   ,@MasterSupplierIdentificationID INT
   ,@RoleID INT
   ,@IsActive BIT = 1
AS
    BEGIN
        SET NOCOUNT ON;

        IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkMasterSupplierUser] WITH (NOLOCK) WHERE [UserID] = @UserID AND [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID)
            BEGIN
                INSERT  INTO [dbo].[LinkMasterSupplierUser]
					([UserID]
					,[MasterSupplierIdentificationID]
					,[RoleID]
					,[IsActive])
                VALUES
					(@UserID
					,@MasterSupplierIdentificationID
					,@RoleID
					,@IsActive);
            END
        ELSE
            BEGIN
                UPDATE
                    [dbo].[LinkMasterSupplierUser]
                SET
                    [IsActive] = @IsActive
				   ,[RoleID] = @RoleID
                WHERE
                    [UserID] = @UserID
                    AND [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
            END
    END
GO
