USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestContactType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a AddUpdateLinkRequestContactType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestContactType]
(   
    @LinkRequestContactTypeID INT
   ,@ContactTypeID INT
   ,@RequestContactID INT
   ,@CreatedDate DATETIME
   ,@CreatedUserID INT
   ,@EditDate  DATETIME
   ,@EditUserID INT
   ,@LinkRequestContactTypeIDOut INT OUTPUT
 )
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@LinkRequestContactTypeID = 0)
        BEGIN

            INSERT INTO [dbo].[LinkRequestContactType]
				([ContactTypeID]
				,[RequestContactID]
				,[CreatedDate]
			    ,[CreatedUserID]
			    ,[EditDate]
			    ,[EditUserID]
			   )
            VALUES
				(@ContactTypeID
				,@RequestContactID
				,@CreatedDate
				,@CreatedUserID
				,@EditDate
				,@EditUserID
				);

            SET @LinkRequestContactTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[LinkRequestContactType]
            SET
                 [ContactTypeID] = @ContactTypeID
                ,[RequestContactID] = @RequestContactID
				,[CreatedDate] = @CreatedDate
				,[CreatedUserID] = @CreatedUserID
				,[EditDate] = @EditDate
				,[EditUserID] = @EditUserID
            WHERE
                LinkRequestContactTypeID = @LinkRequestContactTypeID;

            SET @LinkRequestContactTypeIDOut = @LinkRequestContactTypeID;
        END
END
GO
