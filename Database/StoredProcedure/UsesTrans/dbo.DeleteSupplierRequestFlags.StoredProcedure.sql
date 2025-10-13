USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSupplierRequestFlags]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-30
-- Description:	Delete Request Flags
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSupplierRequestFlags]
	@RequestSupplierIdentificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	--Get Request Details
	DECLARE @RequestID INT
			,@RequestDetailID INT
			,@ErrorMessage NVARCHAR(4000)
		    ,@ErrorSeverity INT
		    ,@ErrorState INT;

	BEGIN TRY
		BEGIN TRANSACTION;
	
		DECLARE @RequestTable TABLE
			([RequestID] INT
			,[RequestDetailID] INT);

		INSERT INTO @RequestTable
		SELECT 
			 B.[RequestID]
			,B.[RequestDetailID]
		FROM [dbo].[LinkRequestSupplier] A WITH(NOLOCK)
		INNER JOIN [dbo].[RequestDetail] B WITH(NOLOCK) ON [B].[RequestID] = [A].[RequestID]
		INNER JOIN [dbo].[MDRequestAction] C WITH(NOLOCK) ON C.[RequestActionID] = B.[RequestDetailActionID]
												AND C.[Name] = 'AddSupplierFlag'
		INNER JOIN [dbo].[MDRequestState] D WITH(NOLOCK) ON D.[RequestStateID] = B.[RequestStateID]
												AND D.[Name] <> 'Closed'
		WHERE 
			A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;

		--GET ALL Flags
		DECLARE @SupplierFlag TABLE
			([RequestSupplierFlagID] INT);

		INSERT INTO @SupplierFlag
		SELECT 
			A.[RequestSupplierFlagID] 
		FROM [dbo].[LinkRequestSupplierFlag] A WITH(NOLOCK)
		INNER JOIN [dbo].[RequestSupplierFlag] B WITH(NOLOCK) ON [B].[RequestSupplierFlagID] = [A].[RequestSupplierFlagID]
		INNER JOIN [dbo].[MDSubset] C WITH(NOLOCK) ON C.[SubsetID] = B.[SubsetID] 
										AND C.[Name] = 'Members/Directors'
		INNER JOIN @RequestTable D ON D.[RequestDetailID] = A.[RequestDetailID];

		IF EXISTS (SELECT 1 FROM [dbo].[RequestDetail] WHERE [RequestID] = @RequestID AND [RequestDetailID] <> @RequestDetailID)
			BEGIN
				-- ****** Dont remove entire request *****--
				DELETE FROM A
				FROM [dbo].[RequestGovEmployeeDepartment] A
				INNER JOIN @SupplierFlag B ON B.[RequestSupplierFlagID] = A.[RequestSupplierFlagID];

				DELETE FROM A 
				FROM [dbo].[LinkRequestSupplierSupplierFlag] A
				INNER JOIN @SupplierFlag B ON B.[RequestSupplierFlagID] = A.[RequestSupplierFlagID];

				DELETE FROM A 
				FROM [dbo].[LinkRequestSupplierFlag] A
				INNER JOIN @SupplierFlag B ON B.[RequestSupplierFlagID] = A.[RequestSupplierFlagID];

				DELETE FROM A 
				FROM [dbo].[RequestSupplierFlag] A
				INNER JOIN @SupplierFlag B ON B.[RequestSupplierFlagID] = A.[RequestSupplierFlagID];

				DELETE FROM [dbo].[RequestDetail] WHERE [RequestDetailID] = @RequestDetailID;
			END
		ELSE
			BEGIN
				exec DeleteRequest @RequestID;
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
