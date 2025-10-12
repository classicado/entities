USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDAccreditationBody]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Inserts or updates a MDAccreditationBody
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDAccreditationBody]
	 @AccreditationBodyID INT
	,@ParentAccreditationBodyID INT
	,@Name VARCHAR(500)
	,@Description VARCHAR(500)
	,@IsActive BIT
	,@Selectable Bit
	,@TFSTaskNumber VARCHAR(100)
	,@MDAccreditationIDOut INT OUT
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@AccreditationBodyID = 0)
		BEGIN
			INSERT INTO [dbo].[MDAccreditationBody]
				([ParentAccreditationBodyID]
				,[Name]
				,[Description]
				,[IsActive]
				,[Selectable]
				,[TFSTaskNumber]
				)
			VALUES
				(@ParentAccreditationBodyID
				,@Name
				,@Description
				,@IsActive
				,@Selectable
				,@TFSTaskNumber);

			SET @MDAccreditationIDOut = SCOPE_IDENTITY();
		END
	ELSE
		BEGIN
			UPDATE [dbo].[MDAccreditationBody] SET
				[ParentAccreditationBodyID] = @ParentAccreditationBodyID
				,[Name] = @Name
				,[Description] = @Description
				,[IsActive] = @IsActive 
				,[TFSTaskNumber] = @TFSTaskNumber
				,[Selectable] = @Selectable
 			WHERE 
				[AccreditationBodyID] = @AccreditationBodyID;

			SET @MDAccreditationIDOut = @AccreditationBodyID;
		END
END

GO
