USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterSupplierIdentification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MasterSupplierIdentification
-- =============================================
CREATE   PROCEDURE [dbo].[AddUpdateMasterSupplierIdentification]
    @MasterSupplierIdentificationID INT
    ,@SupplierNumber VARCHAR(11)
    ,@SupplierInactiveReason VARCHAR(60)
    ,@IsAssociated BIT
    ,@IsActive BIT
    ,@SupplierInactiveDate DATETIME
    ,@CreateUserID INT
    ,@CreatedDate DATETIME
    ,@EditUserID INT
    ,@EditDate DATETIME
    ,@HaveBankAccount BIT = 1
    ,@MasterSupplierIdentificationIDOut INT OUTPUT
    ,@SupplierStateID Int = 0
    ,@TmpExpiryDate DateTime = '1900-01-01'
    ,@TmpExtendReason Varchar(100) = ''
AS
    BEGIN
        SET NOCOUNT ON;

		--Check to insert
        IF (@MasterSupplierIdentificationID = 0)
            BEGIN
                INSERT INTO [dbo].[MasterSupplierIdentification]
					([SupplierNumber]
					,[SupplierInactiveReason]
					,[IsAssociated]
					,[IsActive]
					,[SupplierInactiveDate]
					,[CreateUserID]
					,[CreatedDate]
					,[EditUserID]
					,[EditDate]
					,[SupplierRegistrationSecurityNumber]
					,[HaveBankAccount]
					,[SupplierStateID]
					,[TmpExpiryDate]
					,[TmpExtendReason])
                VALUES
					(@SupplierNumber
					,@SupplierInactiveReason
					,@IsAssociated
					,@IsActive
					,@SupplierInactiveDate
					,@CreateUserID
					,@CreatedDate
					,@EditUserID
					,@EditDate					
					,NEWID()
					,@HaveBankAccount
					,@SupplierStateID
					,@TmpExpiryDate
					,@TmpExtendReason);

                SET @MasterSupplierIdentificationIDOut = SCOPE_IDENTITY();
            END
        ELSE
            BEGIN

				if @IsActive = 0 AND @SupplierInactiveReason <> '' AND @SupplierInactiveReason  is not null AND @SupplierStateID = 2 
					BEGIN 
						INSERT INTO [dbo].[DeletedSupplierRecordsLog] (
							[MasterSupplierIdentificationID],
							[SupplierNumber],
							[SupplierInactiveReason],
							[IsActive],
							[SupplierInactiveDate],
							[CreateUserID],
							[CreatedDate],
							[MDsupplierstateID]
						)
						VALUES (
							@MasterSupplierIdentificationID,
							@SupplierNumber,
							@SupplierInactiveReason,
							@IsActive,
							@SupplierInactiveDate,
							@CreateUserID,
							@CreatedDate,
							@SupplierStateID
						); 
					END

                UPDATE
                    [dbo].[MasterSupplierIdentification]
                SET
				[SupplierNumber] = @SupplierNumber
				,[SupplierInactiveReason] = @SupplierInactiveReason
				,[IsAssociated] = @IsAssociated
				,[IsActive] = @IsActive
				,[SupplierInactiveDate] = @SupplierInactiveDate
				,[CreateUserID] = @CreateUserID
				,[CreatedDate] = @CreatedDate
				,[EditUserID] = @EditUserID
				,[EditDate] = @EditDate
				,[HaveBankAccount] = @HaveBankAccount
				,[SupplierStateID] = @SupplierStateID
				,[TmpExpiryDate] = @TmpExpiryDate
				,[TmpExtendReason] = @TmpExtendReason
                WHERE
                    [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
    
                SET @MasterSupplierIdentificationIDOut = @MasterSupplierIdentificationID;
            END
    END
GO
