USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterContactType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkMasterContactType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterContactType]
(
    @LinkMasterContactTypeID INT
   ,@ContactTypeID INT
   ,@MasterContactID INT
   ,@CreatedDate DATETIME
   ,@CreatedUserID INT
   ,@EditDate  DATETIME
   ,@EditUserID INT
   ,@LinkMasterContactTypeIDOut INT OUTPUT
)
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@LinkMasterContactTypeID = 0)
        BEGIN
            INSERT  INTO [dbo].[LinkMasterContactType]
				([ContactTypeID]
				,[MasterContactID]
				,[CreatedDate]
			    ,[CreatedUserID]
			    ,[EditDate]
			    ,[EditUserID]
				)
            VALUES
				(@ContactTypeID
                ,@MasterContactID
				,@CreatedDate
				,@CreatedUserID
				,@EditDate
				,@EditUserID
				);

            SET @LinkMasterContactTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[LinkMasterContactType]
            SET
                 [ContactTypeID] = @ContactTypeID
                ,[MasterContactID] = @MasterContactID
				,[CreatedDate] = @CreatedDate
				,[CreatedUserID] = @CreatedUserID
				,[EditDate] = @EditDate
				,[EditUserID] = @EditUserID
            WHERE
                LinkMasterContactTypeID = @LinkMasterContactTypeID;

            SET @LinkMasterContactTypeIDOut = @LinkMasterContactTypeID;
        END
END
GO
