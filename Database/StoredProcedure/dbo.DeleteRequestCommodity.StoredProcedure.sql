USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestCommodity]    Script Date: 2025-10-12 12:09:42 PM ******/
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
CREATE PROCEDURE [dbo].[DeleteRequestCommodity] 
	@RequestCommodityID INT,
	@RequestCommodityRemoved BIT Output,
	@RequestRemoved Bit Output
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @RequestID INT
		   ,@RequestDetailID INT
		   ,@RequestSupplierIdentificationID INT
		   ,@ErrorMessage NVARCHAR(4000)
		   ,@ErrorSeverity INT
		   ,@ErrorState INT
		   ,@CommodityGroupRemoved BIT;

	SET @RequestCommodityRemoved = 0;
	SET @RequestRemoved = 0;

	BEGIN TRY
		BEGIN TRANSACTION
		--Get relevant Data
		SELECT 
			 @RequestDetailID = C.[RequestDetailID]
			,@RequestID = C.[RequestID]
			,@RequestSupplierIdentificationID = F.[RequestSupplierIdentificationID]
		FROM [dbo].[RequestCommodity] A
		INNER JOIN [dbo].[LinkRequestCommodity] B ON B.[RequestCommodityID] = A.[RequestCommodityID]
		INNER JOIN [dbo].[RequestDetail] C ON C.[RequestDetailID] = B.[RequestDetailID]
		INNER JOIN [dbo].[Request] D ON D.[RequestID] = C.[RequestID] AND D.[RequestStateID] = 1 --Created
		INNER JOIN [dbo].[LinkRequestSupplier] E ON E.[RequestID] = D.[RequestID]
		INNER JOIN [dbo].[RequestSupplierIdentification] F ON [F].[RequestSupplierIdentificationID] = [E].[RequestSupplierIdentificationID]
		WHERE 
			A.[RequestCommodityID] = @RequestCommodityID;

		IF EXISTS (SELECT 1 FROM [dbo].[RequestDetail] WHERE [RequestID] = @RequestID AND [RequestDetailID] <> @RequestDetailID)
			BEGIN
				-- ****** Dont remove entire request *****--
				DELETE FROM [dbo].[LinkRequestCommodity] WHERE [RequestDetailID] = @RequestDetailID AND [RequestCommodityID] = @RequestCommodityID;
				DELETE FROM [dbo].[LinkRequestSupplierCommodity] WHERE [RequestCommodityID] = @RequestCommodityID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				--DELETE FROM [dbo].[RequestCommodityGroup] WHERE [RequestCommodityID] = @RequestCommodityID
				EXEC [dbo].[DeleteRequestCommodityGroup] 0, @RequestCommodityID, @CommodityGroupRemoved OUTPUT
				DELETE FROM [dbo].[RequestCommodityLocation] WHERE [RequestCommodityID] = @RequestCommodityID

				IF EXISTS(SELECT * FROM [dbo].[RequestCommodityProvince] WITH(NOLOCK) WHERE RequestCommodityID = @RequestCommodityID)
				BEGIN
					DELETE FROM [dbo].[RequestCommodityProvince] WHERE [RequestCommodityID] = @RequestCommodityID
				END

				DELETE FROM [dbo].[RequestCommodity] WHERE [RequestCommodityID] = @RequestCommodityID;
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
				
				SET @RequestCommodityRemoved = 1;
				SET @RequestRemoved = 0;	
			END
		ELSE
			BEGIN
				-- Remove entire Request
				DELETE FROM [dbo].[LinkRequestCommodity] WHERE [RequestDetailID] = @RequestDetailID AND [RequestCommodityID] = @RequestCommodityID;
				DELETE FROM [dbo].[LinkRequestSupplierCommodity] WHERE [RequestCommodityID] = @RequestCommodityID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestSupplier] WHERE [RequestID] = @RequestID AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[LinkRequestSupplierUser] WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID

				--DELETE FROM [dbo].[RequestCommodityGroup] WHERE [RequestCommodityID] = @RequestCommodityID
				EXEC [dbo].[DeleteRequestCommodityGroup] 0, @RequestCommodityID, @CommodityGroupRemoved OUTPUT
				DELETE FROM [dbo].[RequestCommodityLocation] WHERE [RequestCommodityID] = @RequestCommodityID

				IF EXISTS(SELECT * FROM [dbo].[RequestCommodityProvince] WITH(NOLOCK) WHERE RequestCommodityID = @RequestCommodityID)
				BEGIN
					DELETE FROM [dbo].[RequestCommodityProvince] WHERE [RequestCommodityID] = @RequestCommodityID
				END

				DELETE FROM [dbo].[RequestCommodity] WHERE [RequestCommodityID] = @RequestCommodityID;
				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
				DELETE FROM [dbo].[RequestSupplierIdentification] WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
				DELETE FROM [dbo].[Request] WHERE [RequestID] = @RequestID;

				SET @RequestCommodityRemoved = 1;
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
