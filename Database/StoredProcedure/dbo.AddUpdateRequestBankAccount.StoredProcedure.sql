USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-12
-- Description:	Inserts or updates a RequestBankAccount
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016-03-07
-- Description:	Added new columns: IsForeignBankAccount
--								   AddressLine1
--								   AddressLine2
--								   CountryID
--								   PostalCode
-- Author:		Wickus Odendaal
-- Create date: 2016-07-27
-- Description:	Added new columns: Title
--								   Initials
--								   FirstName
--								   LastName
-- Author:		Wickus Odendaal
-- Create date: 2016-10-17
-- Description:	Added new column: IsIdentifierLinkedAtBank
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestBankAccount]
	 @RequestBankAccountID INT
	,@RequestSupplierIdentificationID INT
	,@MasterSupplierIdentificationID INT
	,@BankAccountTypeID INT
	,@BankName VARCHAR(50)
	,@BranchNumber VARCHAR(50)
	,@BranchName VARCHAR(50)
	,@AccountNumber VARCHAR(50)
	,@AccountHolder VARCHAR(500)
	,@IsPreferredAccount BIT
	,@ActiveStartDate DATETIME
	,@ActiveEndDate DATETIME
	,@IsActive BIT
	,@CreatedUserID INT
	,@CreatedDate DATETIME
	,@EditUserID INT
	,@EditDate DATETIME
	,@MasterBankAccountID INT
	,@RequestBankAccountIDOut INT OUTPUT
	,@BankID INT
	,@IsForeignBankAccount BIT = 0
	,@AddressLine1 VARCHAR(50) = NULL
	,@AddressLine2 VARCHAR(250) = NULL
	,@CountryID INT = NULL
	,@PostalCode VARCHAR(4) = NULL
	,@Title VARCHAR(6) = NULL
	,@Initials VARCHAR(8) = NULL
	,@FirstName	NVARCHAR(35) = NULL
	,@LastName VARCHAR(60) = NULL
	,@IsIdentifierLinkedAtBank BIT = NULL
	,@IsSharedFundingAccount Bit = 0
	,@IsSIImport Bit = 0
	,@BankVerificationStatusID2 Int = 0
	,@BankVerificationStatusID Int = 0
	,@IsPersonalAccount Bit = 0
	,@BankAccountStateID Int = 1
	,@SubmitDate DATETIME = null
AS
BEGIN
    SET NOCOUNT ON;

	-- Check if is prefered is not already in the system
	IF (@RequestBankAccountID = 0)
		BEGIN
			IF EXISTS (SELECT 1 FROM [dbo].[LinkRequestSupplierBankAccount] A WITH(NOLOCK)
						INNER JOIN [dbo].[RequestBankAccount] B WITH(NOLOCK) ON B.[RequestBankAccountID] = A.[RequestBankAccountID] AND [IsPreferredAccount] = 1
						WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
			)
			BEGIN
				SET @IsPreferredAccount = 0;
			END
		END


	-- Update current requests to be inactive and not prefered
    IF (@IsActive = 1 AND @IsPreferredAccount = 1)
	BEGIN
		IF EXISTS (SELECT
						1
					FROM
						[dbo].[LinkRequestSupplierBankAccount] WITH(NOLOCK)
					WHERE
						RequestSupplierIdentificationID = @RequestSupplierIdentificationID
						AND [RequestBankAccountID] <> @RequestBankAccountID)
        UPDATE
            [dbo].[RequestBankAccount]
        SET
			[IsPreferredAccount] = 0,
			[IsSIImport] = 0
        WHERE
            [RequestBankAccountID] IN (
            SELECT
                [RequestBankAccountID]
            FROM
                [dbo].[LinkRequestSupplierBankAccount] WITH(NOLOCK)
            WHERE
                [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
                AND [RequestBankAccountID] <> @RequestBankAccountID);
	END

	--If no other preffered account exists make this one preffered
	--DECLARE @PrefferedCount Int = 0
	--EXEC GetBankAccountDetailsList @RequestSupplierIdentificationID, @MasterSupplierIdentificationID, @PrefferedCount Output

	--IF(@PrefferedCount = 0)
	--BEGIN
	--	SET @IsPreferredAccount = 1;
	--END

	---------------------------------------------------------------------------------------------
	--Insert new record
    IF (@RequestBankAccountID = 0)
        BEGIN
            INSERT INTO [dbo].[RequestBankAccount]
                    ([BankAccountTypeID]
                    ,[BankName]
                    ,[BranchNumber]
                    ,[BranchName]
                    ,[AccountNumber]
                    ,[AccountHolder]
                    ,[IsPreferredAccount]
                    ,[ActiveStartDate]
                    ,[ActiveEndDate]
                    ,[IsActive]
                    ,[CreatedUserID]
                    ,[CreatedDate]
                    ,[EditUserID]
                    ,[EditDate]
                    ,[MasterBankAccountID]
					,[BankID]
					,[IsForeignBankAccount]
					,[AddressLine1]
					,[AddressLine2]
					,[CountryID]
					,[PostalCode]
					,[Title]
					,[Initials]
					,[FirstName]
					,[LastName]
					,[IsIdentifierLinkedAtBank]
					,[IsSharedFundingAccount]
					,[IsSIImport]
					,[BankVerificationStatusID2]
					,[BankVerificationStatusID]
					,[IsPersonalAccount]
					,[BankAccountStateID]
					,[SubmitDate])
            VALUES
                    (@BankAccountTypeID
                    ,@BankName
                    ,@BranchNumber
                    ,@BranchName
                    ,@AccountNumber
                    ,UPPER(@AccountHolder)
                    ,@IsPreferredAccount
                    ,@ActiveStartDate
                    ,@ActiveEndDate
                    ,@IsActive
                    ,@CreatedUserID
                    ,@CreatedDate
                    ,@EditUserID
                    ,@EditDate
                    ,@MasterBankAccountID
					,@BankID
					,@IsForeignBankAccount
					,@AddressLine1
					,@AddressLine2
					,@CountryID
					,@PostalCode
					,UPPER(@Title)
					,UPPER(@Initials)
					,UPPER(@FirstName)
					,UPPER(@LastName)
					,@IsIdentifierLinkedAtBank
					,@IsSharedFundingAccount
					,@IsSIImport
					,@BankVerificationStatusID2
					,@BankVerificationStatusID
					,@IsPersonalAccount
					,@BankAccountStateID
					,@SubmitDate);

            SET @RequestBankAccountIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
		---------------------------------------------------------------------
		-- Update record
            UPDATE
                [dbo].[RequestBankAccount]
            SET
                [BankAccountTypeID] = @BankAccountTypeID
                ,[BankName] = @BankName
                ,[BranchNumber] = @BranchNumber
                ,[BranchName] = @BranchName
                ,[AccountNumber] = @AccountNumber
                ,[AccountHolder] = UPPER(@AccountHolder)
                ,[IsPreferredAccount] = @IsPreferredAccount
                ,[ActiveStartDate] = @ActiveStartDate
                ,[ActiveEndDate] = @ActiveEndDate
                ,[IsActive] = @IsActive
                ,[CreatedUserID] = @CreatedUserID
                ,[CreatedDate] = @CreatedDate
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
                ,[MasterBankAccountID] = @MasterBankAccountID
				,[BankID] = @BankID
				,[IsForeignBankAccount] = @IsForeignBankAccount
				,[AddressLine1] = @AddressLine1
				,[AddressLine2] = @AddressLine2
				,[CountryID] = @CountryID
				,[PostalCode] = @PostalCode
				,[Title] = UPPER(@Title)
				,[Initials] = UPPER(@Initials)
				,[FirstName] = UPPER(@FirstName)
				,[LastName] = UPPER(@LastName)
				,[IsIdentifierLinkedAtBank] = @IsIdentifierLinkedAtBank
				,[IsSharedFundingAccount] = @IsSharedFundingAccount
				,[IsSIImport] = @IsSIImport
				,[BankVerificationStatusID2] = @BankVerificationStatusID2
				,[BankVerificationStatusID] = @BankVerificationStatusID
				,[IsPersonalAccount] = @IsPersonalAccount
				,[BankAccountStateID] = @BankAccountStateID
				,[SubmitDate] = @SubmitDate
            WHERE
                [RequestBankAccountID] = @RequestBankAccountID;

            SET @RequestBankAccountIDOut = @RequestBankAccountID;
        END
END
GO
