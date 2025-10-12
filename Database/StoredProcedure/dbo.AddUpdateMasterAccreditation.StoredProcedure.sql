USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterAccreditation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Inserts or updates a MasterAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterAccreditation]
	 @MasterAccreditationID INT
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
	,@MasterAccreditationIDOut INT OUT
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@MasterAccreditationID = 0)
		BEGIN
			INSERT INTO [dbo].[MasterAccreditation]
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
				,[CreatedUserID])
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
				,@CreatedUserID);

			SET @MasterAccreditationIDOut = SCOPE_IDENTITY();
		END
	ELSE
		BEGIN
			UPDATE [dbo].[MasterAccreditation] SET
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
			WHERE 
				[MasterAccreditationID] = @MasterAccreditationID;

			SET @MasterAccreditationIDOut = @MasterAccreditationID;
		END
END
GO
