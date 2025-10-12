USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestOwnershipNonNaturalRequest]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestOwnershipNonNaturalRequest] 
(
	@RequestOwnershipNonNaturalID Int,
	@RequestRemoved Bit Output
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	SET @RequestRemoved = 0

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
		FROM [dbo].[RequestOwnershipNonNatural] A
		INNER JOIN [dbo].[LinkRequestOwnershipNonNatural] B ON B.[RequestOwnershipNonNaturalID] = A.[RequestOwnershipNonNaturalID]
		INNER JOIN [dbo].[RequestDetail] C ON C.[RequestDetailID] = B.[RequestDetailID]
		INNER JOIN [dbo].[Request] D ON D.[RequestID] = C.[RequestID] AND D.[RequestStateID] = 1 --Created
		INNER JOIN [dbo].[LinkRequestSupplier] E ON E.[RequestID] = D.[RequestID]
		INNER JOIN [dbo].[RequestSupplierIdentification] F ON [F].[RequestSupplierIdentificationID] = [E].[RequestSupplierIdentificationID]
		WHERE 
			A.[RequestOwnershipNonNaturalID] = @RequestOwnershipNonNaturalID;


		IF EXISTS (SELECT 1 FROM [dbo].[RequestDetail] WHERE [RequestID] = @RequestID AND [RequestDetailID] <> @RequestDetailID)
			BEGIN
				-- ****** Dont remove entire request *****--
				DELETE FROM [dbo].[LinkRequestSupplierOwnershipNonNatural] WHERE [RequestOwnershipNonNaturalID] = @RequestOwnershipNonNaturalID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestOwnershipNonNatural] WHERE [RequestDetailID] = @RequestDetailID AND [RequestOwnershipNonNaturalID] = @RequestOwnershipNonNaturalID;
				DELETE FROM [dbo].[RequestOwnershipNonNatural] WHERE [RequestOwnershipNonNaturalID] = @RequestOwnershipNonNaturalID;
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
			END
		ELSE
			BEGIN
				-- Remove entire Request
				DELETE FROM [dbo].[LinkRequestSupplierUser] WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestSupplierOwnershipNonNatural] WHERE [RequestOwnershipNonNaturalID] = @RequestOwnershipNonNaturalID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestOwnershipNonNatural] WHERE [RequestDetailID] = @RequestDetailID AND [RequestOwnershipNonNaturalID] = @RequestOwnershipNonNaturalID;
				DELETE FROM [dbo].[LinkRequestSupplier] WHERE [RequestID] = @RequestID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[RequestOwnershipNonNatural] WHERE [RequestOwnershipNonNaturalID] = @RequestOwnershipNonNaturalID;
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
