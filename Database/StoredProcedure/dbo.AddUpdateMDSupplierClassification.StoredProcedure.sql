USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSupplierClassification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDSupplierClassification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSupplierClassification]
	 @SupplierClassificationID INT
	,@Name varchar(50)
	,@Code INT = NULL
	,@Isactive BIT
	,@EffectiveDate DATETIME = '1900-01-01'
	,@SupplierClassificationIDOut INT OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@SupplierClassificationID = 0)
		BEGIN
			INSERT INTO [dbo].[MDSupplierClassification]
			        ([SupplierClassificationID]
			        ,[Code]
			        ,[Name]
			        ,[IsActive]
			        ,[EffectiveDate])
			VALUES
			        (@SupplierClassificationID
			        ,@Code
			        ,@Name
			        ,@Isactive
			        ,@EffectiveDate);

			SET @SupplierClassificationIDOut = SCOPE_IDENTITY();
		END
	ELSE
		BEGIN
			UPDATE [dbo].[MDSupplierClassification]
			SET
				 [Code] = @Code
				,[Name] = @Name
				,[IsActive] = @Isactive
				,[EffectiveDate] = @EffectiveDate
			WHERE
				[SupplierClassificationID] = @SupplierClassificationID;

			SET @SupplierClassificationIDOut = @SupplierClassificationID;
		END
END
GO
