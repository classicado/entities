USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterOwnershipDirectorType]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified MasterOwnershipDirectorType
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterOwnershipDirectorType]
    @MasterOwnershipID INT
AS
    BEGIN
        SET NOCOUNT ON;

        DELETE FROM
            [dbo].[MasterOwnershipDirectorType]
        WHERE
            [MasterOwnershipID] = @MasterOwnershipID;
    END
GO
