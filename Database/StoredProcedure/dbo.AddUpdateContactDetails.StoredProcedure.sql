USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateContactDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a ContactDetails
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/02/28
-- Description:	Added column [IsInternationalCellNo]
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/09/07
-- Description:	Removed column [IsInternationalCellNo]
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateContactDetails]
     @ContactDetailsID INT
    ,@UserID INT
    ,@RequestContactID INT
    ,@Email VARCHAR(50)
    ,@Name VARCHAR(250)
    ,@Surname VARCHAR(250)
    ,@TelephoneNumber VARCHAR(50)
    ,@CellphoneNumber VARCHAR(50)
    ,@FaxNumber VARCHAR(50)
    ,@TollFreeNumber VARCHAR(50)
    ,@WebsiteAddress VARCHAR(50)
    ,@CreatedUserID INT
    ,@CreateDate DATETIME
    ,@EditUserID INT
    ,@EditDate DATETIME
    ,@IDTypeID INT
    ,@SAIDNumber VARCHAR(50)
    ,@ForeignIDNumber VARCHAR(50)
    ,@ForeignPassportNumber VARCHAR(50)
    ,@WorkPermit VARCHAR(50)
	,@ContactDetailsIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@ContactDetailsID = 0)
        BEGIN
            INSERT INTO [dbo].[ContactDetails]
				([UserID]
				,[RequestContactID]
				,[Email]
				,[Name]
				,[Surname]
				,[TelephoneNumber]
				,[CellphoneNumber]
				,[FaxNumber]
				,[TollFreeNumber]
				,[WebsiteAddress]
				,[CreatedUserID]
				,[CreateDate]
				,[EditUserID]
				,[EditDate]
				,[IDTypeID]
				,[SAIDNumber]
				,[ForeignIDNumber]
				,[ForeignPassportNumber]
				,[WorkPermit])
            VALUES
				(@UserID
				,@RequestContactID
				,@Email
				,@Name
				,@Surname
				,@TelephoneNumber
				,@CellphoneNumber
				,@FaxNumber
				,@TollFreeNumber
				,@WebsiteAddress
				,@CreatedUserID
				,@CreateDate
				,@EditUserID
				,@EditDate
				,@IDTypeID
				,@SAIDNumber
				,@ForeignIDNumber
				,@ForeignPassportNumber
				,@WorkPermit);

            SET @ContactDetailsIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[ContactDetails]
            SET
                 [UserID] = @UserID
                ,[RequestContactID] = @RequestContactID
                ,[Email] = @Email
                ,[Name] = @Name
                ,[Surname] = @Surname
                ,[TelephoneNumber] = @TelephoneNumber
                ,[CellphoneNumber] = @CellphoneNumber
                ,[FaxNumber] = @FaxNumber
                ,[TollFreeNumber] = @TollFreeNumber
                ,[WebsiteAddress] = @WebsiteAddress
                ,[CreatedUserID] = @CreatedUserID
                ,[CreateDate] = @CreateDate
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
                ,[IDTypeID] = @IDTypeID
                ,[SAIDNumber] = @SAIDNumber
                ,[ForeignIDNumber] = @ForeignIDNumber
                ,[ForeignPassportNumber] = @ForeignPassportNumber
                ,[WorkPermit] = @WorkPermit
            WHERE
                ContactDetailsID = @ContactDetailsID;

            SET @ContactDetailsIDOut = @ContactDetailsID;
        END
END
GO
