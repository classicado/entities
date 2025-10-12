USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterOwnership]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nico Hougaard
-- Create date: 9-Jul-2015
-- Description:	Inserts or updates a MasterOwnership
-- =============================================
CREATE     PROCEDURE [dbo].[AddUpdateMasterOwnership]
    @MasterOwnershipID INT
   ,@CountryID INT
   ,@IDTypeID INT
   ,@DirectorStatusID INT
   ,@IDNumber VARCHAR(50)
   ,@SAIDNumber VARCHAR(50)
   ,@ForeignIDNUmber VARCHAR(50)
   ,@ForeignPassportNumber VARCHAR(50)
   ,@WorkPermitNumber VARCHAR(50)
   ,@Name VARCHAR(500)
   ,@Surname VARCHAR(500)
   ,@AppointmentDate DATETIME
   ,@IsActive BIT
   ,@CeatedUserID INT
   ,@CreatedDate DATETIME
   ,@EditUserID INT
   ,@EditDate DATETIME
   ,@LastValidationDate DATETIME
   ,@MasterOwnershipIDOut INT OUTPUT
   ,@SuburbID Int = null
   ,@IsSIImport Bit = 0
   ,@IsOwner Bit = 0
   ,@CellphoneNumber Varchar(50) = ''
   ,@Email Varchar(50) = ''
   ,@GenderID Int = null
   ,@EthnicGroupID Int = null
   ,@OwnershipPercentage Numeric(18,2) = 0
   ,@SACompanyRegistrationNumber varchar(50) = ''
   ,@SATrustNumber varchar(50) = ''
   ,@NonProfitOrganisationNumber varchar(50) = ''
   ,@CIPCOriginalNumber varchar(50) = ''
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
    IF (@MasterOwnershipID = 0)
        BEGIN
            INSERT INTO [dbo].[MasterOwnership]
				([CountryID]
				,[IDTypeID]
				,[DirectorStatusID]
				,[IDNumber]
				,[SAIDNumber]
				,[ForeignIDNUmber]
				,[ForeignPassportNumber]
				,[WorkPermitNumber]
				,[Name]
				,[Surname]
				,[AppointmentDate]
				,[IsActive]
				,[CeatedUserID]
				,[CreatedDate]
				,[EditUserID]
				,[EditDate]
				,[LastValidationDate]
				,[SuburbID]
				,[IsSIImport]
				,[IsOwner]
				,[CellphoneNumber]
				,[Email]
				,[GenderID]
				,[EthnicGroupID]
				,[OwnershipPercentage]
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
				(@CountryID
				,@IDTypeID
				,@DirectorStatusID
				,@IDNumber
				,@SAIDNumber
				,@ForeignIDNUmber
				,@ForeignPassportNumber
				,@WorkPermitNumber
				,@Name
				,@Surname
				,@AppointmentDate
				,@IsActive
				,@CeatedUserID
				,@CreatedDate
				,@EditUserID
				,@EditDate
				,@LastValidationDate
				,@SuburbID
				,@IsSIImport
				,@IsOwner
				,@CellphoneNumber
				,@Email
				,@GenderID
				,@EthnicGroupID
				,@OwnershipPercentage
				,@SACompanyRegistrationNumber
				,@SATrustNumber
				,@NonProfitOrganisationNumber
				,@CIPCOriginalNumber
				,@OwnershipSource
				,@OwnershipLastValidationDate,@ForceNumber 
			    ,@IDMilitaryNumber 
			    ,@DoctorsName 
			    ,@DoctorsSurname 
			    ,@PracticeNumber 
			    ,@DateIssued
				,@DRDateIssued);
            SET @MasterOwnershipIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MasterOwnership]
            SET
				[CountryID] = @CountryID
                ,[IDTypeID] = @IDTypeID
                ,[DirectorStatusID] = @DirectorStatusID
                ,[IDNumber] = @IDNumber
                ,[SAIDNumber] = @SAIDNumber
                ,[ForeignIDNUmber] = @ForeignIDNUmber
                ,[ForeignPassportNumber] = @ForeignPassportNumber
                ,[WorkPermitNumber] = @WorkPermitNumber
                ,[Name] = @Name
                ,[Surname] = @Surname
                ,[AppointmentDate] = @AppointmentDate
                ,[IsActive] = @IsActive
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
				,[LastValidationDate] = @LastValidationDate
				,SuburbID = @SuburbID
				,IsSIImport = @IsSIImport
				,IsOwner = @IsOwner
				,CellphoneNumber = @CellphoneNumber
				,Email = @Email
				,GenderID = @GenderID
				,EthnicGroupID = @EthnicGroupID
				,OwnershipPercentage = @OwnershipPercentage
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
                [MasterOwnershipID] = @MasterOwnershipID;

            SET @MasterOwnershipIDOut = @MasterOwnershipID;
        END
END
GO
