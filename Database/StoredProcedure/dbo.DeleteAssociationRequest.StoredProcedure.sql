USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteAssociationRequest]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY
-- Create date: 2015-06-26
-- Description:	Remove created state association request
-- Usage:		EXEC dbo.[DeleteAssociationRequest] 15
-- =============================================
CREATE PROCEDURE [dbo].[DeleteAssociationRequest] 
	@AssociationID INT,
	@RemoveFullRequestOut bit OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @RequestID INT
		   ,@RequestDetailID INT
		   ,@SupplierIdentificationIDRequestor INT
		   ,@SupplierIdentificationIDRequested INT
		   ,@ErrorMessage NVARCHAR(4000)
		   ,@ErrorSeverity INT
		   ,@ErrorState INT

	BEGIN TRY
		BEGIN TRANSACTION
		--Get relevant Data
		SELECT 
			@SupplierIdentificationIDRequestor = A.RequestSupplierIdentificationIDRequestor,
			@SupplierIdentificationIDRequested = A.RequestSupplierIdentificationIDRequested,
			@RequestDetailID = B.RequestDetailID,
			@RequestID = C.RequestID
		FROM RequestSupplierAssociation A
		INNER JOIN LinkRequestAssociation B ON A.RequestAssociationID = B.RequestAssociationID
		INNER JOIN RequestDetail C ON C.RequestDetailID = B.RequestDetailID
		WHERE A.RequestAssociationID = @AssociationID


		IF EXISTS (SELECT 1 FROM [dbo].[RequestDetail] WHERE [RequestID] = @RequestID AND [RequestDetailID] <> @RequestDetailID)
			BEGIN
				-- ****** Dont remove entire request *****--
				DELETE FROM [dbo].LinkRequestAssociation WHERE [RequestDetailID] = @RequestDetailID AND RequestAssociationID = @AssociationID;
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
				DELETE FROM [dbo].[RequestSupplierAssociation] WHERE RequestAssociationID = @AssociationID
				--This will remove the requested details that have also been added for the same request
				DELETE [dbo].linkRequestSupplier WHERE RequestSupplierIdentificationID = @SupplierIdentificationIDRequested
				DELETE [dbo].RequestSupplierIdentification WHERE RequestSupplierIdentificationID = @SupplierIdentificationIDRequested

				SET @RemoveFullRequestOut = 0;
			END
		ELSE
			BEGIN
				-- Remove entire Request 

				-- Link Request Supplier User --
				DELETE FROM [dbo].[LinkRequestSupplierUser] WHERE [RequestSupplierIdentificationID] IN
				(SELECT 
					A.[RequestSupplierIdentificationID] 
					FROM [dbo].[LinkRequestSupplierUser] A
					INNER JOIN [dbo].[LinkRequestSupplier] B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID] AND B.[RequestID] = @RequestID);

				DELETE FROM [dbo].[LinkRequestAssociation] WHERE [RequestDetailID] = @RequestDetailID AND RequestAssociationID = @AssociationID;
				DELETE [dbo].linkRequestSupplier WHERE RequestSupplierIdentificationID = @SupplierIdentificationIDRequestor
				DELETE [dbo].linkRequestSupplier WHERE RequestSupplierIdentificationID = @SupplierIdentificationIDRequested
				DELETE FROM [dbo].[RequestSupplierAssociation] WHERE RequestAssociationID = @AssociationID
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
				DELETE FROM [dbo].[RequestSupplierIdentification] WHERE [RequestSupplierIdentificationID] = @SupplierIdentificationIDRequestor;
				DELETE FROM [dbo].[RequestSupplierIdentification] WHERE [RequestSupplierIdentificationID] = @SupplierIdentificationIDRequested;
				DELETE FROM [dbo].[Request] WHERE [RequestID] = @RequestID;

				SET @RemoveFullRequestOut = 1;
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
