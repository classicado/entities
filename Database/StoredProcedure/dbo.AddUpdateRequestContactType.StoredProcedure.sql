USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestContactType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a AddUpdateRequestContactType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestContactType]
(   
    @RequestContactTypeID INT
   ,@ContactTypeID INT
   ,@RequestContactID INT
   ,@RequestContactTypeIDOut INT OUTPUT
 )
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@RequestContactTypeID = 0)
        BEGIN

            INSERT INTO [dbo].[RequestContactType]
				([ContactTypeID]
				,[RequestContactID])
            VALUES
				(@ContactTypeID
				,@RequestContactID);

            SET @RequestContactTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[RequestContactType]
            SET
                 [ContactTypeID] = @ContactTypeID
                ,[RequestContactID] = @RequestContactID
            WHERE
                RequestContactTypeID = @RequestContactTypeID;

            SET @RequestContactTypeIDOut = @RequestContactTypeID;
        END
END
GO
