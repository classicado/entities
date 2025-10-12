USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSupplierSubClassification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDSupplierSubClassification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSupplierSubClassification]
	 @SupplierSubClassificationID INT
	,@Name NCHAR(20)
	,@Code VARCHAR(10)
	,@IsActive BIT
	,@EffectiveDate datetime = '1900-01-01'
	,@SupplierSubClassificationIDOut INT OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@SupplierSubClassificationID = 0)
		BEGIN
			INSERT INTO [dbo].[MDSupplierSubClassification]
				([SupplierSubClassificationID]
				,[Name]
				,[Code]
				,[IsActive]
				,[EffectiveDate])
			VALUES
				(@SupplierSubClassificationID
				,@Name
				,@Code
				,@IsActive
				,@EffectiveDate);

			SET @SupplierSubClassificationIDOut = SCOPE_IDENTITY()
		END
	ELSE
		BEGIN
			UPDATE [dbo].[MDSupplierSubClassification] SET
				 [Name] = @Name
				,[Code] = @Code
				,[IsActive] = @IsActive
				,[EffectiveDate] = @EffectiveDate
			WHERE
				[SupplierSubClassificationID] = @SupplierSubClassificationID;

			SET @SupplierSubClassificationIDOut = @SupplierSubClassificationID;
		END
END

GO
