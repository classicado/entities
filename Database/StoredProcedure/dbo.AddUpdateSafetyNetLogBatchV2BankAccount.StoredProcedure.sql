USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSafetyNetLogBatchV2BankAccount]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSafetyNetLogBatchV2BankAccount]
(
	@SafetyNetLogBatchV2BankAccountID int,
	@SafetyNetLogBatchV2SupplierID Int,
	@Lineidentifier varchar(max),
	@MasterBankID int,
	@BankCode varchar(max),
	@BranchName varchar(max),
	@BankBranchNumber varchar(max),
	@BankAccountType varchar(max),
	@BankAccountNumber varchar(max),
	@BankAccountStatus varchar(max),
	@ReasonCode varchar(max),
	@Verified bit,
	@Processed bit,
	@UtilityMessage varchar(max),
	@SafetyNetLogBatchV2BankAccountIDOut int output
)
AS
BEGIN
	SET NOCOUNT ON;
	
	INSERT INTO [dbo].[SafetyNetLogBatchV2BankAccounts]
			   ([SafetyNetLogBatchV2SupplierID]
			   ,[Lineidentifier]
			   ,[MasterBankID]
			   ,[BankCode]
			   ,[BranchName]
			   ,[BankBranchNumber]
			   ,[BankAccountType]
			   ,[BankAccountNumber]
			   ,[BankAccountStatus]
			   ,[ReasonCode]
			   ,[Verified]
			   ,[Processed]
			   ,[UtilityMessage])
		 VALUES
			   (@SafetyNetLogBatchV2SupplierID
			   ,@Lineidentifier
			   ,@MasterBankID
			   ,@BankCode
			   ,@BranchName
			   ,@BankBranchNumber
			   ,@BankAccountType
			   ,@BankAccountNumber
			   ,@BankAccountStatus
			   ,@ReasonCode
			   ,@Verified
			   ,@Processed
			   ,@UtilityMessage)

	SET @SafetyNetLogBatchV2BankAccountIDOut = SCOPE_IDENTITY()
END
GO
