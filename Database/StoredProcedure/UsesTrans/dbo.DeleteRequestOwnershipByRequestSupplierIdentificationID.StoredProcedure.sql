USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestOwnershipByRequestSupplierIdentificationID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-06-09
-- Description:	Delete the specified Request Ownership using RequestSupplierIdentificationID
-- Usage:		EXEC [dbo].[DeleteRequestOwnershipByRequestSupplierIdentificationID] 12
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestOwnershipByRequestSupplierIdentificationID]
    @RequestSupplierIdentificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE  @ErrorMessage NVARCHAR(4000)
		    ,@ErrorSeverity INT
			,@ErrorState INT;

	BEGIN TRY
		BEGIN TRANSACTION;

		DECLARE @RequestID INT;

		SELECT @RequestID = [RequestID] FROM [dbo].[LinkRequestSupplier] WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;

		DECLARE @RequestOwnershipID TABLE
		([RequestOwnershipID] int NOT NULL);

		INSERT INTO @RequestOwnershipID
			([RequestOwnershipID])
		(SELECT 
			A.[RequestOwnershipID]
		FROM [dbo].[LinkRequestOwnership] A WITH(NOLOCK)
		INNER JOIN (SELECT [RequestDetailID], [RequestID] FROM [dbo].[RequestDetail] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDRequestAction] B ON [B].[RequestActionID] = [A].[RequestDetailActionID]
				AND B.[Name] = 'AddOwnership'
		)  B  ON B.[RequestDetailID] = A.[RequestDetailID]
		INNER JOIN (SELECT [RequestID] FROM [dbo].[Request] WITH(NOLOCK) WHERE [RequestID] = @RequestID) C ON C.[RequestID] = B.[RequestID]);
			

		DELETE A 
		FROM [dbo].[LinkRequestOwnership] A
		INNER JOIN @RequestOwnershipID B ON B.[RequestOwnershipID] = A.[RequestOwnershipID];

		DELETE A 
		FROM [dbo].[LinkRequestSupplierOwnership] A
		INNER JOIN @RequestOwnershipID B ON B.[RequestOwnershipID] = A.[RequestOwnershipID];

		DELETE A
		FROM [dbo].[RequestOwnershipDirectorType] A
		INNER JOIN @RequestOwnershipID B ON [B].[RequestOwnershipID] = [A].[RequestOwnershipID];

		DELETE A
		FROM [dbo].[RequestOwnership] A
		INNER JOIN @RequestOwnershipID B ON [B].[RequestOwnershipID] = [A].[RequestOwnershipID];

		DELETE A
		FROM
		[dbo].[RequestDetail] A
		INNER JOIN [dbo].[MDRequestAction] E ON E.[RequestActionID] = A.[RequestDetailActionID]
												AND E.[Name] = 'AddOwnership'
		INNER JOIN [dbo].[Request] B ON B.[RequestID] = A.[RequestID]
		INNER JOIN [dbo].[LinkRequestSupplier] C ON [C].[RequestID] = [B].[RequestID]
					AND C.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
		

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
	END  CATCH
END

GO
