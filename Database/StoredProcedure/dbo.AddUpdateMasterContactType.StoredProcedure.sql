USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterContactType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MasterContactType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterContactType]
(
    @MasterContactTypeID INT
   ,@ContactTypeID INT
   ,@MasterContactID INT
   ,@MasterContactTypeIDOut INT OUTPUT
)
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@MasterContactTypeID = 0)
        BEGIN
            INSERT  INTO [dbo].[MasterContactType]
				([ContactTypeID]
				,[MasterContactID])
            VALUES
				(@ContactTypeID
                ,@MasterContactID);

            SET @MasterContactTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MasterOwnershipDirectorType]
            SET
                 [DirectorTypeID] = @ContactTypeID
                ,[MasterOwnershipID] = @MasterContactID
            WHERE
                MasterOwnershipDirectorTypeID = @MasterContactTypeID;

            SET @MasterContactTypeIDOut = @MasterContactTypeID;
        END
END
GO
