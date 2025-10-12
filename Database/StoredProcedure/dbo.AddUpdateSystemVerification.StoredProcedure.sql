USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSystemVerification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestVerification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSystemVerification]
    @SystemVerificationID INT
   ,@Name VARCHAR(50)
   ,@SystemVerificationIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@SystemVerificationID = 0)
        BEGIN
            INSERT INTO [dbo].[SystemVerification]
				([Name])
            VALUES
                (@Name);

            SET @SystemVerificationIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[RequestVerification]
            SET
                [Name] = @Name
            WHERE
                [SystemVerificationID] = @SystemVerificationID;

            SET @SystemVerificationIDOut = @SystemVerificationID;
        END
END

GO
