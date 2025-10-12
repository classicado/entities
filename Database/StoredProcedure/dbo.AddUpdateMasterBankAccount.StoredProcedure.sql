USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-12
-- Description:	Inserts or updates a MasterBankAccount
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
CREATE PROCEDURE [dbo].[AddUpdateMasterBankAccount]
	 @RequestID INT = 0
	,@MasterSupplierIdentificationID INT
	,@MasterBankAccountID INT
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
	,@MasterBankAccountIDOut INT OUTPUT
	,@BankVerificationStatusID INT = 0
	,@BankVerificationResponseID INT = 0
	,@BankVerificationDate DATETIME = '1900/01/01'
	,@BankID Int = 0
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
	,@IsPersonalAccount Bit = 0
	,@BankAccountStateID Int = 1
	,@SendPriotiryVerification bit = null
AS
BEGIN
    SET NOCOUNT ON;
	--Update all exsisting records to be not prefferd
	IF (@IsActive = 1 AND @IsPreferredAccount = 1)
	BEGIN
	IF EXISTS (SELECT 1 FROM [dbo].[LinkMasterBankAccount] WITH(NOLOCK)
				WHERE [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID 
					AND [MasterBankAccountID] <> @MasterBankAccountID)
		BEGIN
			if(@RequestID > 0)
			BEGIN
				DECLARE @RequestDetailID INT
						,@RequestBankAccountID INT
			
				-- Create new sub set request --
				INSERT INTO [dbo].[RequestDetail]
					([RequestID]
					,[RequestDetailActionID]
					,[RequestStateID]
					,[CreatedUserID]
					,[CreatedDate]
					,[EditUserID]
					,[EditDate]
					)
				VALUES
					(@RequestID
					,(SELECT [RequestActionID] FROM [dbo].[MDRequestAction] WHERE [Name] = 'EditBankAccount')
					,(SELECT [RequestStateID] FROM [dbo].[MDRequestState] WHERE [Name] = 'Verification Not Required')
					,@EditUserID
					,GETDATE()
					,@EditUserID
					,GETDATE())

				SELECT @RequestDetailID = SCOPE_IDENTITY();
			
				-- Create new Request Bank Detail --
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
					,[BankAccountStateID])
				(SELECT 
					 B.[BankAccountTypeID]
					,B.[BankName]
					,B.[BranchNumber]
					,B.[BranchName]
					,B.[AccountNumber]
					,UPPER(B.[AccountHolder])
					,0 [IsPreferredAccount]
					,B.[ActiveStartDate]
					,B.[ActiveEndDate]
					,B.[IsActive]
					,B.[CreatedUserID]
					,B.[CreatedDate]
					,B.[EditUserID]
					,GETDATE()
					,B.[MasterBankAccountID]
					,B.[BankID]
					,B.[IsForeignBankAccount]
					,B.[AddressLine1]
					,B.[AddressLine2]
					,B.[CountryID]
					,B.[PostalCode]
					,UPPER(B.[Title])
					,UPPER((B.[Initials]))
					,UPPER(B.[FirstName])
					,UPPER(B.[LastName])
					,[IsIdentifierLinkedAtBank]
					,[IsSharedFundingAccount]
					,[IsSIImport]
					,[BankVerificationStatusID2]
					,[BankVerificationStatusID]
					,B.IsPersonalAccount
					,B.BankAccountStateID
				FROM [dbo].[LinkMasterBankAccount] A WITH(NOLOCK)
				INNER JOIN [dbo].[MasterBankAccount] B WITH(NOLOCK) ON B.[MasterBankAccountID] = A.[MasterBankAccountID]
				WHERE 
					A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID 
					AND A.[MasterBankAccountID] <> @MasterBankAccountID);
			
				SELECT @RequestBankAccountID = SCOPE_IDENTITY();
			
				-- Add request into link Request Bank Account --
				INSERT INTO [dbo].[LinkRequestBankAccount]
					([RequestDetailID]
					,[RequestBankAccountID])
				VALUES
					(@RequestDetailID
					,@RequestBankAccountID);
			END

			-- Update all master records to be not prefered
			UPDATE [dbo].[MasterBankAccount] SET 
					[IsPreferredAccount] = 0,
					[IsSIImport] = 0
				WHERE 
					[MasterBankAccountID] IN
					(SELECT 
						[MasterBankAccountID] 
					 FROM [dbo].[LinkMasterBankAccount] WITH(NOLOCK)
					 WHERE 
						[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID 
						AND [MasterBankAccountID] <> @MasterBankAccountID);
		END
	END

	--Check to insert
    IF (@MasterBankAccountID = 0)
        BEGIN
			INSERT INTO [dbo].[MasterBankAccount]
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
				,[BankVerificationStatusID]
				,[BankVerificationResponseID]
				,[BankVerificationDate]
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
				,[IsPersonalAccount]
				,[BankAccountStateID])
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
				,@BankVerificationStatusID
				,@BankVerificationResponseID
				,@BankVerificationDate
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
				,@IsPersonalAccount
				,@BankAccountStateID);

            SET @MasterBankAccountIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN

			IF @IsPreferredAccount = 1
			BEGIN
				Update c
				set IsPreferredAccount = 0
			    from LinkMasterBankAccount a
				inner join MasterSupplierIdentification b on a.MasterSupplierIdentificationID = b.MasterSupplierIdentificationID
				inner join MasterBankAccount c on c.MasterBankAccountID = a.MasterBankAccountID
				where b.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
			END

            UPDATE
                [dbo].[MasterBankAccount]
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
				,[BankVerificationStatusID] = @BankVerificationStatusID
				,[BankVerificationResponseID] = @BankVerificationResponseID
				,[BankVerificationDate] = @BankVerificationDate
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
				,[IsPersonalAccount] = @IsPersonalAccount
				,[BankAccountStateID] = @BankAccountStateID
				,[SendPriotiryVerification] = @SendPriotiryVerification
            WHERE
                [MasterBankAccountID] = @MasterBankAccountID;

            SET @MasterBankAccountIDOut = @MasterBankAccountID;

			---Insert log table
	If NOT Exists(select 1 from [dbo].[MasterBankAccount]
			              where [MasterBankAccountID] = @MasterBankAccountID
		   AND [BankAccountTypeID] = @BankAccountTypeID
           AND [BankName] = @BankName
           AND [BranchNumber] = @BranchNumber
           AND [BranchName] = @BranchName
           AND [AccountNumber] = @AccountNumber
           AND [AccountHolder] = @AccountHolder
           AND [IsPreferredAccount] = @IsPreferredAccount
           AND [IsActive] = @IsActive
           AND [CreatedUserID] = @CreatedUserID
           AND [EditUserID] = @EditUserID
           AND [BankVerificationStatusID] = @BankVerificationStatusID
           AND [BankVerificationResponseID] = @BankVerificationResponseID
           AND [BankID] = @BankID 
           AND [IsForeignBankAccount] = @IsForeignBankAccount
           AND [AddressLine1] = @AddressLine1
           AND [AddressLine2] = @AddressLine2
           AND [CountryID] = @CountryID
           AND [PostalCode] = @PostalCode
           AND [Title] = @Title
           AND [Initials] = @Initials
           AND [FirstName] = @FirstName
           AND [LastName] = @LastName
           AND [IsIdentifierLinkedAtBank] = @IsIdentifierLinkedAtBank
           AND [IsSharedFundingAccount] = @IsSharedFundingAccount
           AND [IsSIImport] = @IsSIImport
           AND [BankVerificationStatusID2] = @BankVerificationStatusID2
           AND [IsPersonalAccount] = @IsPersonalAccount
           AND [BankAccountStateID] = @BankAccountStateID
           AND [SendPriotiryVerification] = @SendPriotiryVerification)
	  BEGIN
	    	INSERT INTO [dbo].[MasterBankAccountLog]
           ([CreatedUserLogId]
           ,[MasterBankAccountID]
           ,[BankAccountTypeID]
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
           ,[BankVerificationStatusID]
           ,[BankVerificationResponseID]
           ,[BankVerificationDate]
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
           ,[IsPersonalAccount]
           ,[BankAccountStateID]
           ,[SendPriotiryVerification])
     VALUES
           (@EditUserID
           ,@MasterBankAccountID
           ,@BankAccountTypeID
           ,@BankName
           ,@BranchNumber
           ,@BranchName
           ,@AccountNumber
           ,@AccountHolder
           ,@IsPreferredAccount
           ,@ActiveStartDate
           ,@ActiveEndDate
           ,@IsActive
           ,@CreatedUserID
           ,@CreatedDate
           ,@EditUserID
           ,@EditDate
           ,@BankVerificationStatusID
           ,@BankVerificationResponseID
           ,@BankVerificationDate
           ,@BankID
           ,@IsForeignBankAccount
           ,@AddressLine1
           ,@AddressLine2
           ,@CountryID
           ,@PostalCode
           ,@Title
           ,@Initials
           ,@FirstName
           ,@LastName
           ,@IsIdentifierLinkedAtBank
           ,@IsSharedFundingAccount
           ,@IsSIImport
           ,@BankVerificationStatusID2
           ,@IsPersonalAccount
           ,@BankAccountStateID
           ,@SendPriotiryVerification)
	  END
	-------------------

        END
END
GO
