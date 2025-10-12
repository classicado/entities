USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestCIDBGradingInformation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-27
-- Description:	Add request grading information from CIDB
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestCIDBGradingInformation]
	@RequestCIDBGradingInformationID INT = 0,
	@MasterCIDBGradingInformationID INT = 0,
    @RequestAccreditationID INT,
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
   ,@RequestCIDBGradingInformationIDOut INT OUT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;


	IF @RequestCIDBGradingInformationID = 0 
	BEGIN
		INSERT INTO [dbo].[RequestCIDBGradingInformation]
			   ([RequestAccreditationID]
			   --,[StatusText]
			   ,[ContractorName]
			   ,[ContractorCRSNumber]
			   ,[ContractorRegistrationNumber]
			   ,[IsPotentiallyEmerging]
			   ,[ProvinceText]
			   ,[ContactPersonName]
			   ,[ContactPersonEmailAddress]
			   ,[ContactPersonTelephone]
			   ,[Action]
			   ,[MasterCIDBGradingInformationID]
			   ,[CreatedUserID]
			   ,[CreatedDate]
			   ,[EditUserID]
			   ,[EditDate])
		 VALUES(@RequestAccreditationID,
				@ContractorName,
				@ContractorCRSNumber,
				@ContractorRegistrationNumber,
				@IsPotentiallyEmerging,
				@ProvinceText,
				@ContactPersonName,
				@ContactPersonEmailAddress,
				@ContactPersonTelephone,
				@Action,
				@MasterCIDBGradingInformationID,
				@CreatedUserID,
				@CreatedDate,
				@EditUserID,
				@EditDate)
	END
	ELSE
	BEGIN
		UPDATE [dbo].[RequestCIDBGradingInformation]
		SET		[RequestAccreditationID] = @RequestAccreditationID
			   ,[ContractorName] = @ContractorName
			   ,[ContractorCRSNumber] = @ContractorCRSNumber
			   ,[ContractorRegistrationNumber] = @ContractorRegistrationNumber
			   ,[IsPotentiallyEmerging] = @IsPotentiallyEmerging
			   ,[ProvinceText] = @ProvinceText
			   ,[ContactPersonName] = @ContactPersonName
			   ,[ContactPersonEmailAddress] = @ContactPersonEmailAddress
			   ,[ContactPersonTelephone] = @ContactPersonTelephone
			   ,[Action] = @Action
			   ,[EditUserID] = @EditUserID
			   ,[EditDate] = @EditDate
		WHERE [RequestCIDBGradingInformationID] = @RequestCIDBGradingInformationID
	END

    SET @RequestCIDBGradingInformationIDOut = SCOPE_IDENTITY();

END


GO
