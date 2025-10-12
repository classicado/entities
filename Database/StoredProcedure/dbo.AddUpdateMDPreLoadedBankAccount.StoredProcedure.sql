USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDPreLoadedBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDPreLoadedBankAccount]
(
	@PreLoadedBankAccountID Int,
	@IDNumber Varchar(50),
	@OoSNumber Varchar(36),
	@OoSType Varchar(15),
	@IsVerified Bit,
	@Title Varchar(6),
	@Initials Varchar(8),
	@FirstName Varchar(35),
	@LastNameCompanyName Varchar(60),
	@BankCode Varchar(6),
	@BranchName Varchar(32),
	@BranchNumber Varchar(6),
	@AccountType Varchar(6),
	@AccountNumber Varchar(15),
	@AccountStatus Varchar(5),
	@ReasonCode Varchar(8),
	@PreLoadedBankAccountIDOut Int Output,
	@BankVerificationStatusID Int,
	@BankVerificationStatusID2 Int
)
AS
BEGIN
	SET NOCOUNT ON;

    IF(@PreLoadedBankAccountID = 0)
	BEGIN
		INSERT INTO [dbo].[MDPreLoadedBankAccounts]
			   ([IDNumber]
			   ,[OoSNumber]
			   ,[OoSType]
			   ,[IsVerified]
			   ,[Title]
			   ,[Initials]
			   ,[FirstName]
			   ,[LastNameCompanyName]
			   ,[BankCode]
			   ,[BranchName]
			   ,[BranchNumber]
			   ,[AccountType]
			   ,[AccountNumber]
			   ,[AccountStatus]
			   ,[ReasonCode]
			   ,[CreatedDate]
			   ,[EditDate]
			   ,[BankVerificationStatusID]
			   ,[BankVerificationStatusID2])
		 VALUES
			   (@IDNumber
			   ,@OoSNumber
			   ,@OoSType
			   ,@IsVerified
			   ,@Title
			   ,@Initials
			   ,@FirstName
			   ,@LastNameCompanyName
			   ,@BankCode
			   ,@BranchName
			   ,@BranchNumber
			   ,@AccountType
			   ,@AccountNumber
			   ,@AccountStatus
			   ,@ReasonCode
			   ,Getdate()
			   ,Getdate()
			   ,@BankVerificationStatusID
			   ,@BankVerificationStatusID2)

		SET @PreLoadedBankAccountIDOut = SCOPE_IDENTITY()
	END ELSE
	BEGIN
		UPDATE [dbo].[MDPreLoadedBankAccounts]
		   SET [IDNumber] = @IDNumber
			  ,[OoSNumber] = @OoSNumber
			  ,[OoSType] = @OoSType
			  ,[IsVerified] = @IsVerified
			  ,[Title] = @Title
			  ,[Initials] = @Initials
			  ,[FirstName] = @FirstName
			  ,[LastNameCompanyName] = @LastNameCompanyName
			  ,[BankCode] = @BankCode
			  ,[BranchName] = @BranchName
			  ,[BranchNumber] = @BranchNumber
			  ,[AccountType] = @AccountType
			  ,[AccountNumber] = @AccountNumber
			  ,[AccountStatus] = @AccountStatus
			  ,[ReasonCode] = @ReasonCode
			  ,[EditDate] = Getdate()
			  ,[BankVerificationStatusID] = @BankVerificationStatusID
			  ,[BankVerificationStatusID2] = @BankVerificationStatusID2
		 WHERE
			PreLoadedBankAccountID = @PreLoadedBankAccountID

		SET @PreLoadedBankAccountIDOut = @PreLoadedBankAccountID
	END
END
GO
