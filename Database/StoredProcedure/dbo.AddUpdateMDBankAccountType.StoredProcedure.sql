USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDBankAccountType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Inserts or updates a MDBankAccountType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDBankAccountType]
    @BankAccountTypeID INT
   ,@Name VARCHAR(50)
   ,@Description VARCHAR(250)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@BankAccountTypeIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@BankAccountTypeID = 0)
        BEGIN
            INSERT INTO [dbo].[MDBankAccountType]
				([Name]
				,[Description]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@Name
				,@Description
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @BankAccountTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDBankAccountType]
            SET
                 [Name] = @Name
                ,[Description] = @Description
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [BankAccountTypeID] = @BankAccountTypeID;

            SET @BankAccountTypeIDOut = @BankAccountTypeID;
        END
END

GO
