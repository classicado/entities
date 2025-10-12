USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestAccreditation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Delete the specified RequestAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestAccreditation]
	 @RequestAccreditationID INT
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
		BEGIN TRANSACTION;
		--Get relevant Data
		SELECT 
			 @RequestDetailID = C.[RequestDetailID]
			,@RequestID = C.[RequestID]
			,@RequestSupplierIdentificationID = F.[RequestSupplierIdentificationID]
		FROM [dbo].[RequestAccreditation] A WITH(NOLOCK)
		INNER JOIN [dbo].[LinkRequestAccreditation] B WITH(NOLOCK) ON B.[RequestAccreditationID] = A.[RequestAccreditationID]
		INNER JOIN [dbo].[RequestDetail] C WITH(NOLOCK) ON C.[RequestDetailID] = B.[RequestDetailID]
		INNER JOIN [dbo].[Request] D WITH(NOLOCK) ON D.[RequestID] = C.[RequestID] AND D.[RequestStateID] = 1 --Created
		INNER JOIN [dbo].[LinkRequestSupplier] E WITH(NOLOCK) ON E.[RequestID] = D.[RequestID]
		INNER JOIN [dbo].[RequestSupplierIdentification] F WITH(NOLOCK) ON [F].[RequestSupplierIdentificationID] = [E].[RequestSupplierIdentificationID]
		WHERE 
			A.[RequestAccreditationID] = @RequestAccreditationID;

		IF EXISTS (SELECT 1 FROM [dbo].[RequestDetail] WITH(NOLOCK) WHERE [RequestID] = @RequestID AND [RequestDetailID] <> @RequestDetailID)
			BEGIN
				-- ****** Dont remove entire request *****--
				DELETE FROM [dbo].[LinkRequestSupplierAccreditation] WHERE [RequestAccreditationID] = @RequestAccreditationID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestAccreditation] WHERE [RequestDetailID] = @RequestDetailID AND [RequestAccreditationID] = @RequestAccreditationID;
				DELETE FROM [dbo].[RequestAccreditation] WHERE [RequestAccreditationID] = @RequestAccreditationID;
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
			END
		ELSE
			BEGIN
				-- Remove entire Request
				DELETE FROM [dbo].[LinkRequestSupplierUser] WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestSupplierAccreditation] WHERE [RequestAccreditationID] = @RequestAccreditationID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestAccreditation] WHERE [RequestDetailID] = @RequestDetailID AND [RequestAccreditationID] = @RequestAccreditationID;
				DELETE FROM [dbo].[LinkRequestSupplier] WHERE [RequestID] = @RequestID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[RequestAccreditation] WHERE [RequestAccreditationID] = @RequestAccreditationID;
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
