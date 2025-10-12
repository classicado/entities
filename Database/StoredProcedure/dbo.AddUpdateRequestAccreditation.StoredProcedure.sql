USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestAccreditation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Inserts or updates a RequestAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestAccreditation]
    @RequestAccreditationID INT
   ,@AccreditationBodyID INT
   ,@AccreditationNumber VARCHAR(100)
   ,@RegistrationDate DATETIME
   ,@ExpiryDate DATETIME
   ,@Description VARCHAR(500)
   ,@IsVerified BIT
   ,@LastVerificationDate DATETIME = NULL
   ,@StatusID INT
   ,@IsActive BIT
   ,@EditDate DATETIME
   ,@EditUser INT
   ,@CreatedDate DATETIME
   ,@CreatedUserID INT
   ,@MasterAccreditationID INT
   ,@RequestAccreditationIDOut INT OUT
   ,@SubmitDate DATETIME = null
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@RequestAccreditationID = 0)
        BEGIN
            INSERT INTO [dbo].[RequestAccreditation]
				([AccreditationBodyID]
				,[AccreditationNumber]
				,[RegistrationDate]
				,[ExpiryDate]
				,[Description]
				,[IsVerified]
				,[LastVerificationDate]
				,[StatusID]
				,[IsActive]
				,[EditDate]
				,[EditUser]
				,[CreatedDate]
				,[CreatedUserID]
				,[MasterAccreditationID]
				,[SubmitDate])
            VALUES
				(@AccreditationBodyID
				,@AccreditationNumber
				,@RegistrationDate
				,@ExpiryDate
				,@Description
				,@IsVerified
				,@LastVerificationDate
				,@StatusID
				,@IsActive
				,@EditDate
				,@EditUser
				,@CreatedDate
				,@CreatedUserID
				,@MasterAccreditationID
				,@SubmitDate);

            SET @RequestAccreditationIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE [dbo].[RequestAccreditation] SET
                 [AccreditationBodyID] = @AccreditationBodyID
                ,[AccreditationNumber] = @AccreditationNumber
                ,[RegistrationDate] = @RegistrationDate
                ,[ExpiryDate] = @ExpiryDate
                ,[Description] = @Description
                ,[IsVerified] = @IsVerified
				,[LastVerificationDate] = @LastVerificationDate
                ,[StatusID] = @StatusID
                ,[IsActive] = @IsActive
                ,[EditDate] = @EditDate
                ,[EditUser] = @EditUser
                ,[CreatedUserID] = @CreatedUserID
                ,[MasterAccreditationID] = @MasterAccreditationID
				,[SubmitDate] = @SubmitDate
            WHERE
                [RequestAccreditationID] = @RequestAccreditationID;

			SET @RequestAccreditationIDOut = @RequestAccreditationID;
        END
END
GO
