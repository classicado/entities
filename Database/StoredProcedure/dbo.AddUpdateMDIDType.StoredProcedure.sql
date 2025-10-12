USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDIDType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDIDType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDIDType]
    @IDTypeID INT
   ,@Name VARCHAR(50)
   ,@Code VARCHAR(10)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@IDTypeIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF ( @IDTypeID = 0 )
        BEGIN
            INSERT  INTO [dbo].[MDIDType]
				([Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @IDTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDIDType]
            SET
                 [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [IDTypeID] = @IDTypeID;

            SET @IDTypeIDOut = @IDTypeID;
        END
END

GO
