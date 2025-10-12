USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkSystemSubsetVerification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSubsetVerification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkSystemSubsetVerification]
     @SystemVerificationID INT
    ,@SystemSubsetID INT
    ,@IsRequired BIT
    ,@OnFailContinue BIT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkSystemVerification] WITH(NOLOCK) WHERE [SystemVerificationID] = @SystemVerificationID AND [SystemSubsetID] = @SystemSubsetID)
        BEGIN
            INSERT INTO [dbo].[LinkSystemVerification]
				([SystemVerificationID]
				,[SystemSubsetID]
				,[IsRequired]
				,[OnFailContinue])
			VALUES
				(@SystemVerificationID
				,@SystemSubsetID
				,@IsRequired
				,@OnFailContinue);
        END
	ELSE
		BEGIN
			UPDATE [dbo].[LinkSystemVerification] SET 
				 [IsRequired] = @IsRequired
				,[OnFailContinue] = @OnFailContinue
			WHERE
				[SystemVerificationID] = @SystemVerificationID 
				AND [SystemSubsetID] = @SystemSubsetID;
		END
END

GO
