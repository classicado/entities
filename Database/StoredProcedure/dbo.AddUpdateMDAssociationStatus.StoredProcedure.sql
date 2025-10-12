USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDAssociationStatus]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDAssociationStatus
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDAssociationStatus]
    @AssociationStatusID INT
   ,@Name VARCHAR(50)
   ,@IsActive BIT
   ,@EffectiveDate DATETIME
   ,@AssociationStatusIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@AssociationStatusID = 0)
        BEGIN
            INSERT  INTO [dbo].[MDAssociationStatus]
				([Name]
				,[IsActive]
				,[EffectiveDate])
            VALUES
				(@Name
				,@IsActive
				,@EffectiveDate);

            SET @AssociationStatusIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MDAssociationStatus]
            SET
                [Name] = @Name
                ,[IsActive] = @IsActive
                ,[EffectiveDate] = @EffectiveDate
            WHERE
                [AssociationStatusID] = @AssociationStatusID;

            SET @AssociationStatusIDOut = @AssociationStatusID
        END
END

GO
