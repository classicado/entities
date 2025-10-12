USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDContactType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDContactType
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDContactType]
	 @ContactTypeID INT
	,@Name VARCHAR(50)
	,@Code VARCHAR(10)
	,@IsActive BIT
	,@EffectiveDate DATETIME = '1900-01-01'
	,@ContactTypeIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@ContactTypeID = 0 )
        BEGIN
            INSERT  INTO [dbo].[MDContactType]
				([ContactTypeID]
				,[Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@ContactTypeID
				,@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

            SET @ContactTypeIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN

            UPDATE
                [dbo].[MDContactType]
            SET
                 [Name] = @Name
                ,[Code] = @Code
                ,[IsActive] = @IsActive
				,[EffectiveDate] = @EffectiveDate
            WHERE
                [ContactTypeID] = @ContactTypeID;

            SET @ContactTypeIDOut = @ContactTypeID;
        END
END

GO
