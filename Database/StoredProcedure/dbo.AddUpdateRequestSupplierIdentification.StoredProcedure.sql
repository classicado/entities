USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestSupplierIdentification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestSupplierIdentification
-- =============================================
--				Change History
-- Author:		Dezi van Vuuren
-- Change date: 2016-02-16
-- Description:	Add supplier request number generator directly into insert proc to prevent deadlocks
-- Author:		Wickus Odendaal
-- Change date: 2016-03-01
-- Description:	Add supplier request number generator directly into insert proc to prevent deadlocks
-- Author:		Jemaine Shezi
-- Change date: 2016-07-18
-- Description:	Added IsListedOnStockExchange to be used for Ownership & BBBEE screens
-- Author:		Jemaine Shezi
-- Change date: 2016-08-02
-- Description:	Removed IsListedOnStockExchange
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestSupplierIdentification]
    @RequestSupplierIdentificationID INT
   ,@SupplierRequestNumber VARCHAR(11)
   ,@SupplierNumber VARCHAR(11)
   ,@SupplierInactiveReason VARCHAR(60)
   ,@IsAssociated BIT
   ,@IsActive BIT
   ,@SupplierInactiveDate DATETIME
   ,@CreateUserID INT
   ,@CreatedDate DATETIME
   ,@EditUserID INT
   ,@EditDate DATETIME
   ,@MasterSupplierIdentificationID INT = NULL
   ,@ImportedFrom VARCHAR(250) = NULL
   ,@OriginalSupplierNumber VARCHAR(500) = NULL
   ,@RequestSupplierIdentificationIDOut INT OUTPUT
   ,@SupplierRequestNumberOut Varchar(50) OUTPUT
   ,@HaveBankAccount BIT = NULL
   ,@SupplierStateID Int = 0
   ,@TmpExpiryDate DateTime = '1900-01-01'
   ,@TmpExtendReason Varchar(100) = ''
   ,@SubmitDate DATETIME = null
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@RequestSupplierIdentificationID = 0)
        BEGIN
            INSERT INTO [dbo].[RequestSupplierIdentification]
				([SupplierRequestNumber]
				,[SupplierNumber]
				,[SupplierInactiveReason]
				,[IsAssociated]
				,[IsActive]
				,[SupplierInactiveDate]
				,[CreateUserID]
				,[CreatedDate]
				,[EditUserID]
				,[EditDate]
				,[MasterSupplierIdentificationID]
				,[ImportedFrom]
				,[OriginalSupplierNumber]
				,[HaveBankAccount]
				,[SupplierStateID]
				,[TmpExpiryDate]
				,[TmpExtendReason]
				,[SubmitDate])
            VALUES
				(@SupplierRequestNumber
				,@SupplierNumber
				,@SupplierInactiveReason
				,@IsAssociated
				,@IsActive
				,@SupplierInactiveDate
				,@CreateUserID
				,@CreatedDate
				,@EditUserID
				,@EditDate
				,@MasterSupplierIdentificationID
				,@ImportedFrom
				,@OriginalSupplierNumber
				,@HaveBankAccount
				,@SupplierStateID
				,@TmpExpiryDate
				,@TmpExtendReason
				,@SubmitDate);

            SET @RequestSupplierIdentificationIDOut = SCOPE_IDENTITY();

			IF(@SupplierRequestNumber = '')
			BEGIN
				SET @SupplierRequestNumber = 'R' + REPLACE(STR(@RequestSupplierIdentificationIDOut, 10), SPACE(1), '0') 

				UPDATE RequestSupplierIdentification
					SET SupplierRequestNumber = @SupplierRequestNumber
				WHERE
					[RequestSupplierIdentificationID] = @RequestSupplierIdentificationIDOut;

				SET @SupplierRequestNumberOut = @SupplierRequestNumber;
			END
        END
    ELSE
        BEGIN
            UPDATE [dbo].[RequestSupplierIdentification] SET
			 [SupplierRequestNumber] = @SupplierRequestNumber
			 ,[SupplierNumber] = @SupplierNumber
			 ,[SupplierInactiveReason] = @SupplierInactiveReason
			 ,[IsAssociated] = @IsAssociated
			 ,[IsActive] = @IsActive
			 ,[SupplierInactiveDate] = @SupplierInactiveDate
			 ,[CreateUserID] = @CreateUserID
			 ,[CreatedDate] = @CreatedDate
			 ,[EditUserID] = @EditUserID
			 ,[EditDate] = @EditDate
			 ,[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
			 ,[ImportedFrom] = @ImportedFrom
			 ,[OriginalSupplierNumber] = @OriginalSupplierNumber
			 ,[HaveBankAccount] = @HaveBankAccount
			 ,[SupplierStateID] = @SupplierStateID
			 ,[TmpExpiryDate] = @TmpExpiryDate
			 ,[TmpExtendReason] = @TmpExtendReason
			 ,[SubmitDate] = @SubmitDate
            WHERE
                [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;

            SET @RequestSupplierIdentificationIDOut = @RequestSupplierIdentificationID;
			SET @SupplierRequestNumberOut = @SupplierRequestNumber;
        END
END

GO
