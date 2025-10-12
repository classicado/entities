USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestOwnershipDirectorType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestOwnershipDirectorType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestOwnershipDirectorType]
    @RequestOwnershipDirectorTypeID INT
   ,@DirectorTypeID INT
   ,@RequestOwnershipID INT
   ,@RequestOwnershipDirectorTypeIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	IF EXISTS(Select 1 from MDDirectorType where DirectorTypeID = @DirectorTypeID)
	BEGIN
        --Check to insert
    IF (@RequestOwnershipDirectorTypeID = 0)
        BEGIN

            INSERT INTO [dbo].[RequestOwnershipDirectorType]
				([DirectorTypeID]
				,[RequestOwnershipID])
            VALUES
				(@DirectorTypeID
				,@RequestOwnershipID);

            SET @RequestOwnershipDirectorTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[RequestOwnershipDirectorType]
            SET
                 [DirectorTypeID] = @DirectorTypeID
                ,[RequestOwnershipID] = @RequestOwnershipID
            WHERE
                RequestOwnershipDirectorTypeID = @RequestOwnershipDirectorTypeID;

            SET @RequestOwnershipDirectorTypeIDOut = @RequestOwnershipDirectorTypeID;
        END
	END
END
GO
