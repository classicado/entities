USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestOwnership2]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestOwnership
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestOwnership2]
	@RequestOwnershipID int,
	@IDTypeID int,
	@DirectorTypeID INT,
	@CountryID INT
	,@DirectorStatusID INT
    ,@IDNumber VARCHAR(50)
    ,@SAIDNumber VARCHAR(50)
    ,@ForeignIDNUmber VARCHAR(50)
    ,@ForeignPassportNumber VARCHAR(50)
    ,@WorkPermitNumber VARCHAR(50)
    ,@Name VARCHAR(50)
    ,@Surname VARCHAR(50)
    ,@AppointmentDate DATETIME
    ,@CeatedUserID INT
    ,@CreatedDate DATETIME
    ,@EditUserID INT
    ,@EditDate DATETIME
    ,@MasterOwnershipID INT
	,@RequestOwnershipIDOut int OUTPUT
	,@SubmitDate DATETIME = null
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@RequestOwnershipID = 0)
		BEGIN
			INSERT INTO [dbo].[RequestOwnership]
			(
				[IDTypeID],
				[IDNumber],
				[SAIDNumber],
				[ForeignIDNUmber],
				[ForeignPassportNumber],
				[WorkPermitNumber],
				[CountryID],
				[Name],
				[Surname],
				[DirectorTypeID],
				[DirectorStatusID],
				[AppointmentDate],
				[CeatedUserID],
				[CreatedDate],
				[EditUserID],
				[EditDate],
				[SubmitDate]
			)
			VALUES
			(
				@IDTypeID,
				@IDNumber,
				@SAIDNumber,
				@ForeignIDNUmber,
				@ForeignPassportNumber,
				@WorkPermitNumber,
				@CountryID,
				@Name,
				@Surname,
				@DirectorTypeID,
				@DirectorStatusID,
				@AppointmentDate,
				@CeatedUserID,
				@CreatedDate,
				@EditUserID,
				@EditDate,
				@SubmitDate
			);

			SET @RequestOwnershipIDOut = SCOPE_IDENTITY();
		END
	ELSE
		BEGIN
			UPDATE [dbo].[RequestOwnership]
			SET
				[IDTypeID] = @IDTypeID,
				[IDNumber] = @IDNumber,
				[SAIDNumber] = @SAIDNumber,
				[ForeignIDNUmber] = @ForeignIDNUmber,
				[ForeignPassportNumber] = @ForeignPassportNumber,
				[WorkPermitNumber] = @WorkPermitNumber,
				[CountryID] = @CountryID,
				[Name] = @Name,
				[Surname] = @Surname,
				[DirectorTypeID] = @DirectorTypeID,
				[DirectorStatusID] = @DirectorStatusID,
				[AppointmentDate] = @AppointmentDate,
				[EditUserID] = @EditUserID,
				[EditDate] = @EditDate,
				[SubmitDate] = @SubmitDate
			WHERE
				RequestOwnershipID = @RequestOwnershipID;

			SET @RequestOwnershipIDOut = @RequestOwnershipID;
		END
END

GO
