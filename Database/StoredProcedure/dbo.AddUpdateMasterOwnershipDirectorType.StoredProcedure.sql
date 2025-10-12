USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterOwnershipDirectorType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MasterOwnershipDirectorType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterOwnershipDirectorType]
    @MasterOwnershipDirectorTypeID INT
   ,@DirectorTypeID INT
   ,@MasterOwnershipID INT
   ,@MasterOwnershipDirectorTypeIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@MasterOwnershipDirectorTypeID = 0)
        BEGIN
            INSERT  INTO [dbo].[MasterOwnershipDirectorType]
				([DirectorTypeID]
				,[MasterOwnershipID])
            VALUES
				(@DirectorTypeID
                ,@MasterOwnershipID);

            SET @MasterOwnershipDirectorTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MasterOwnershipDirectorType]
            SET
                 [DirectorTypeID] = @DirectorTypeID
                ,[MasterOwnershipID] = @MasterOwnershipID
            WHERE
                MasterOwnershipDirectorTypeID = @MasterOwnershipDirectorTypeID;

            SET @MasterOwnershipDirectorTypeIDOut = @MasterOwnershipDirectorTypeID;
        END
END
GO
