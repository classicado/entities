USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteBankAccountRequest]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-26
-- Description:	Remove created state bank account request
-- Usage:		EXEC dbo.[DeleteBankAccountRequest] 1
-- =============================================
CREATE PROCEDURE [dbo].[DeleteBankAccountRequest] 
	 @RequestBankAccountID INT
	,@RequestRemoved BIT OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @RequestID INT
		   ,@RequestDetailID INT
		   ,@RequestSupplierIdentificationID INT
		   ,@ErrorMessage NVARCHAR(4000)
		   ,@ErrorSeverity INT
		   ,@ErrorState INT

	BEGIN TRY
		BEGIN TRANSACTION
		--Get relevant Data
		SELECT 
			 @RequestDetailID = C.[RequestDetailID]
			,@RequestID = C.[RequestID]
			,@RequestSupplierIdentificationID = F.[RequestSupplierIdentificationID]
		FROM [dbo].[RequestBankAccount] A
		INNER JOIN [dbo].[LinkRequestBankAccount] B ON B.[RequestBankAccountID] = A.[RequestBankAccountID]
		INNER JOIN [dbo].[RequestDetail] C ON C.[RequestDetailID] = B.[RequestDetailID]
		INNER JOIN [dbo].[Request] D ON D.[RequestID] = C.[RequestID] AND D.[RequestStateID] = 1 --Created
		INNER JOIN [dbo].[LinkRequestSupplier] E ON E.[RequestID] = D.[RequestID]
		INNER JOIN [dbo].[RequestSupplierIdentification] F ON [F].[RequestSupplierIdentificationID] = [E].[RequestSupplierIdentificationID]
		WHERE 
			A.[RequestBankAccountID] = @RequestBankAccountID;


		--SELECT @RequestDetailID, @RequestID, @RequestSupplierIdentificationID;

		IF EXISTS (SELECT 1 FROM [dbo].[RequestDetail] WHERE [RequestID] = @RequestID AND [RequestDetailID] <> @RequestDetailID)
			BEGIN
				-- ****** Dont remove entire request *****--
				DELETE FROM [dbo].[LinkRequestSupplierBankAccount] WHERE [RequestBankAccountID] = @RequestBankAccountID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestBankAccount] WHERE [RequestDetailID] = @RequestDetailID AND [RequestBankAccountID] = @RequestBankAccountID;
				DELETE FROM [dbo].[LinkRequestBankAccountContacts] WHERE RequestBankAccountID = @RequestBankAccountID;
				DELETE FROM [dbo].[RequestBankAccount] WHERE [RequestBankAccountID] = @RequestBankAccountID;
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
			END
		ELSE
			BEGIN
				-- Remove entire Request
				DELETE FROM [dbo].[LinkRequestSupplierUser] WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestSupplierBankAccount] WHERE [RequestBankAccountID] = @RequestBankAccountID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestBankAccount] WHERE [RequestDetailID] = @RequestDetailID AND [RequestBankAccountID] = @RequestBankAccountID;
				DELETE FROM [dbo].[LinkRequestSupplier] WHERE [RequestID] = @RequestID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestBankAccountContacts] WHERE RequestBankAccountID = @RequestBankAccountID;
				DELETE FROM [dbo].[RequestBankAccount] WHERE [RequestBankAccountID] = @RequestBankAccountID;
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
				DELETE FROM [dbo].[RequestSupplierIdentification] WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[Request] WHERE [RequestID] = @RequestID;
				SET @RequestRemoved = 1;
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
