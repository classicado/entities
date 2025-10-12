USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestContact]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 2015-06-26
-- Description:	Remove created state bank account request
-- Usage:		EXEC dbo.[DeleteRequestContact] 23
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestContact] 
	@RequestContactID INT,
	@RequestRemoved Bit Output
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @RequestID INT
		   ,@RequestDetailID INT
		   ,@RequestSupplierIdentificationID INT
		   ,@UserID INT
		   ,@ErrorMessage NVARCHAR(4000)
		   ,@ErrorSeverity INT
		   ,@ErrorState INT

	SET @RequestRemoved = 0

	BEGIN TRY
		BEGIN TRANSACTION
		--Get relevant Data
		SELECT 
			 @RequestDetailID = C.[RequestDetailID]
			,@RequestID = C.[RequestID]
			,@RequestSupplierIdentificationID = F.[RequestSupplierIdentificationID]
			,@UserID = G.[UserID]
		FROM [dbo].[RequestContact] A
		INNER JOIN [dbo].[LinkRequestContact] B ON B.[RequestContactID] = A.[RequestContactID]
		INNER JOIN [dbo].[RequestDetail] C ON C.[RequestDetailID] = B.[RequestDetailID]
		INNER JOIN [dbo].[Request] D ON D.[RequestID] = C.[RequestID] AND D.[RequestStateID] = 1 --Created
		INNER JOIN [dbo].[LinkRequestSupplier] E ON E.[RequestID] = D.[RequestID]
		INNER JOIN [dbo].[RequestSupplierIdentification] F ON [F].[RequestSupplierIdentificationID] = [E].[RequestSupplierIdentificationID]
		LEFT JOIN [dbo].[LinkRequestContactUser] G ON [G].RequestContactID = A.[RequestContactID]
		WHERE 
			A.[RequestContactID] = @RequestContactID;

		IF EXISTS (SELECT 1 FROM [dbo].[RequestDetail] WHERE [RequestID] = @RequestID AND [RequestDetailID] <> @RequestDetailID)
			BEGIN
				-- ****** Dont remove entire request *****--
				IF EXISTS(SELECT 1 FROM [dbo].[LinkRequestContactUser] WHERE [UserID] = @UserID AND [RequestContactID] = @RequestContactID)
					BEGIN
						DELETE FROM [dbo].[LinkRequestContactUser] WHERE [UserID] = @UserID AND [RequestContactID] = @RequestContactID
					END
				DELETE FROM [dbo].[LinkRequestContact] WHERE [RequestDetailID] = @RequestDetailID AND [RequestContactID] = @RequestContactID;
				DELETE FROM [dbo].[LinkRequestSupplierContact] WHERE [RequestContactID] = @RequestContactID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[RequestContact] WHERE [RequestContactID] = @RequestContactID;
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
				
			END
		ELSE
			BEGIN
				-- Remove entire Request
				IF EXISTS(SELECT 1 FROM [dbo].[LinkRequestContactUser] WHERE [UserID] = @UserID AND [RequestContactID] = @RequestContactID)
					BEGIN
						DELETE FROM [dbo].[LinkRequestContactUser] WHERE [UserID] = @UserID AND [RequestContactID] = @RequestContactID
					END
				DELETE FROM [dbo].[LinkRequestContact] WHERE [RequestDetailID] = @RequestDetailID AND [RequestContactID] = @RequestContactID;
				DELETE FROM [dbo].[LinkRequestSupplierContact] WHERE [RequestContactID] = @RequestContactID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestSupplier] WHERE [RequestID] = @RequestID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestSupplierUser] WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID

				DELETE FROM [dbo].[RequestContact] WHERE [RequestContactID] = @RequestContactID;
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
				DELETE FROM [dbo].[RequestSupplierIdentification] WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[Request] WHERE [RequestID] = @RequestID;

				SET @RequestRemoved = 1
			END

		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		ROLLBACK TRANSACTION;
			
		SET @ErrorMessage = ERROR_MESSAGE();
		SET @ErrorSeverity = ERROR_SEVERITY();
		SET @ErrorState = ERROR_STATE();

		RAISERROR (@ErrorMessage,
				   @ErrorSeverity,
				   @ErrorState);
		RETURN;
	END CATCH
END

GO
