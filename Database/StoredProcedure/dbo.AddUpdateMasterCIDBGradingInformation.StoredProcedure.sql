USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterCIDBGradingInformation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-27
-- Description:	Add master grading information from CIDB
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterCIDBGradingInformation]
	@MasterCIDBGradingInformationID INT = 0,
    @MasterAccreditationID INT,
    @ContractorName VARCHAR(500),
    @ContractorCRSNumber VARCHAR(50),
    @ContractorRegistrationNumber VARCHAR(50),
    @ProvinceText VARCHAR(100),
    @ContactPersonName VARCHAR(500),
    @ContactPersonEmailAddress VARCHAR(100),
    @ContactPersonTelephone VARCHAR(20),
    @Action VARCHAR(250) = NULL,
	@IsPotentiallyEmerging BIT,
	@CreatedUserID INT = NULL,
	@CreatedDate DATETIME = NULL,
	@EditUserID INT,
	@EditDate DATETIME
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;


	IF @MasterCIDBGradingInformationID = 0 
	BEGIN
		INSERT INTO [dbo].[MasterCIDBGradingInformation]
			   ([MasterAccreditationID]
			   ,[ContractorName]
			   ,[ContractorCRSNumber]
			   ,[ContractorRegistrationNumber]
			   ,[ProvinceText]
			   ,[ContactPersonName]
			   ,[ContactPersonEmailAddress]
			   ,[ContactPersonTelephone]
			   ,[Action]
			   ,[IsPotentiallyEmerging] 
			   ,[CreatedUserID]
			   ,[CreatedDate]
			   ,[EditUserID]
			   ,[EditDate])
		 VALUES(@MasterAccreditationID,
				@ContractorName,
				@ContractorCRSNumber,
				@ContractorRegistrationNumber,
				@ProvinceText,
				@ContactPersonName,
				@ContactPersonEmailAddress,
				@ContactPersonTelephone,
				@Action,
				@IsPotentiallyEmerging,
				@CreatedUserID,
				@CreatedDate,
				@EditUserID,
				@EditDate)
	END
	ELSE
	BEGIN
		UPDATE [dbo].[MasterCIDBGradingInformation]
		SET		[MasterAccreditationID] = @MasterAccreditationID
			   ,[ContractorName] = @ContractorName
			   ,[ContractorCRSNumber] = @ContractorCRSNumber
			   ,[ContractorRegistrationNumber] = @ContractorRegistrationNumber
			   ,[ProvinceText] = @ProvinceText
			   ,[ContactPersonName] = @ContactPersonName
			   ,[ContactPersonEmailAddress] = @ContactPersonEmailAddress
			   ,[ContactPersonTelephone] = @ContactPersonTelephone
			   ,[Action] = @Action
			   ,IsPotentiallyEmerging = @IsPotentiallyEmerging
			   ,[EditUserID] = @EditUserID
			   ,[EditDate] = @EditDate
		WHERE [MasterCIDBGradingInformationID] = @MasterCIDBGradingInformationID
	END
END


GO
