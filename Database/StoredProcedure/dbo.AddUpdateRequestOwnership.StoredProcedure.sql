USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestOwnership]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create   PROCEDURE [dbo].[AddUpdateRequestOwnership]
    @RequestOwnershipID INT
   ,@CountryID INT
   ,@IDTypeID INT
   ,@DirectorStatusID INT
   ,@IDNumber VARCHAR(50)
   ,@SAIDNumber VARCHAR(50)
   ,@ForeignIDNUmber VARCHAR(50)
   ,@ForeignPassportNumber VARCHAR(50)
   ,@WorkPermitNumber VARCHAR(50)
   ,@Name VARCHAR(50)
   ,@Surname VARCHAR(50)
   ,@AppointmentDate DATETIME
   ,@IsActive BIT
   ,@CeatedUserID INT
   ,@CreatedDate DATETIME
   ,@EditUserID INT
   ,@EditDate DATETIME
   ,@MasterOwnershipID INT
   ,@LastValidationDate DATETIME
   ,@RequestOwnershipIDOut INT OUTPUT
   ,@SuburbID Int = null
   ,@IsSIImport Bit = 0
   ,@IsOwner Bit = 0
   ,@CellphoneNumber Varchar(50) = ''
   ,@Email Varchar(50) = ''
   ,@GenderID Int = null
   ,@EthnicGroupID Int = null
   ,@OwnershipPercentage Numeric(18,2) = 0
   ,@SubmitDate DATETIME = null
   ,@SACompanyRegistrationNumber VARCHAR(50)
   ,@SATrustNumber VARCHAR(50)
   ,@NonProfitOrganisationNumber VARCHAR(50)
   ,@CIPCOriginalNumber VARCHAR(50)
   ,@OwnershipSource VARCHAR(100) = null
   ,@OwnershipLastValidationDate DATETIME = '1900-01-01 00:00:00.000'
   ,@ForceNumber varchar(50)
   ,@IDMilitaryNumber varchar(50)
   ,@DoctorsName varchar(500)
   ,@DoctorsSurname varchar(500)
   ,@PracticeNumber varchar(50)
   ,@DateIssued  DATETIME = '1900-01-01 00:00:00.000'
   ,@DRDateIssued  DATETIME = '1900-01-01 00:00:00.000'
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@RequestOwnershipID = 0)
        BEGIN
            INSERT INTO [dbo].[RequestOwnership]
				([IDTypeID]
				,[IDNumber]
				,[SAIDNumber]
				,[ForeignIDNUmber]
				,[ForeignPassportNumber]
				,[WorkPermitNumber]
				,[CountryID]
				,[Name]
				,[Surname]
				,[DirectorStatusID]
				,[AppointmentDate]
				,[IsActive]
				,[CeatedUserID]
				,[CreatedDate]
				,[EditUserID]
				,[EditDate]
				,[MasterOwnershipID]
				,[LastValidationDate]
				,[SuburbID]
				,[IsSIImport]
				,[IsOwner]
				,[CellphoneNumber]
				,[Email]
				,[GenderID]
				,[EthnicGroupID]
				,[OwnershipPercentage]
				,[SubmitDate]
				,SACompanyRegistrationNumber
				,SATrustNumber
				,NonProfitOrganisationNumber
				,CIPCOriginalNumber
				,OwnershipSource
				,OwnershipLastValidationDate
				,ForceNumber
				,IDMilitaryNumber
				,DoctorsName
				,DoctorsSurname 
				,PracticeNumber 
				,DateIssued
				,DRDateIssued)
            VALUES
				(@IDTypeID
				,@IDNumber
				,@SAIDNumber
				,@ForeignIDNUmber
				,@ForeignPassportNumber
				,@WorkPermitNumber
				,@CountryID
				,@Name
				,@Surname
				,@DirectorStatusID
				,@AppointmentDate
				,@IsActive
				,@CeatedUserID
				,@CreatedDate
				,@EditUserID
				,@EditDate
				,@MasterOwnershipID
				,@LastValidationDate
				,@SuburbID
				,@IsSIImport
				,@IsOwner
				,@CellphoneNumber
				,@Email
				,@GenderID
				,@EthnicGroupID
				,@OwnershipPercentage
				,@SubmitDate
				,@SACompanyRegistrationNumber
				,@SATrustNumber
				,@NonProfitOrganisationNumber
				,@CIPCOriginalNumber
				,@OwnershipSource
				,@OwnershipLastValidationDate
				,@ForceNumber 
			    ,@IDMilitaryNumber 
			    ,@DoctorsName 
			    ,@DoctorsSurname 
			    ,@PracticeNumber 
			    ,@DateIssued
				,@DRDateIssued);

            SET @RequestOwnershipIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[RequestOwnership]
            SET
				[IDTypeID] = @IDTypeID
                ,[IDNumber] = @IDNumber
                ,[SAIDNumber] = @SAIDNumber
                ,[ForeignIDNUmber] = @ForeignIDNUmber
                ,[ForeignPassportNumber] = @ForeignPassportNumber
                ,[WorkPermitNumber] = @WorkPermitNumber
                ,[CountryID] = @CountryID
                ,[Name] = @Name
                ,[Surname] = @Surname
                ,[DirectorStatusID] = @DirectorStatusID
                ,[AppointmentDate] = @AppointmentDate
                ,[IsActive] = @IsActive
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
                ,[MasterOwnershipID] = @MasterOwnershipID
				,[LastValidationDate] = @LastValidationDate
				,SuburbID = @SuburbID
				,IsSIImport = @IsSIImport
				,IsOwner = @IsOwner
				,CellphoneNumber = @CellphoneNumber
				,Email = @Email
				,GenderID = @GenderID
				,EthnicGroupID = @EthnicGroupID
				,OwnershipPercentage = @OwnershipPercentage
				,SubmitDate = @SubmitDate
				,SACompanyRegistrationNumber = @SACompanyRegistrationNumber
				,SATrustNumber = @SATrustNumber
				,NonProfitOrganisationNumber = @NonProfitOrganisationNumber
				,CIPCOriginalNumber = @CIPCOriginalNumber
				,OwnershipSource = @OwnershipSource				
				,OwnershipLastValidationDate = @OwnershipLastValidationDate		
				,ForceNumber = @ForceNumber
				,IDMilitaryNumber = @IDMilitaryNumber
				,DoctorsName = @DoctorsName
				,DoctorsSurname = @DoctorsSurname
				,PracticeNumber = @PracticeNumber
				,DateIssued = @DateIssued
				,DRDateIssued = @DRDateIssued
            WHERE
                RequestOwnershipID = @RequestOwnershipID;

            SET @RequestOwnershipIDOut = @RequestOwnershipID;
        END
END
GO
