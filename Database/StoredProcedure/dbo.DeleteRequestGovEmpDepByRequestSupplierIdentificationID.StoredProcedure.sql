USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestGovEmpDepByRequestSupplierIdentificationID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-06-08
-- Description:	Delete the Request Gov Employee Department linked to a request
-- Usage:		EXEC dbo.[DeleteRequestGovEmpDepByRequestSupplierIdentificationID] 1
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestGovEmpDepByRequestSupplierIdentificationID]
	@RequestSupplierIdentificationID INT
AS
BEGIN
	SET NOCOUNT ON;

    DECLARE  @RequestDetailID INT
			,@ErrorMessage NVARCHAR(4000)
		    ,@ErrorSeverity INT
			,@ErrorState INT;

	BEGIN TRY
		BEGIN TRANSACTION;
		
		-- Get Request Details --
		SELECT 
			 @RequestDetailID = B.[RequestDetailID]
		FROM [dbo].[LinkRequestSupplier] A WITH(NOLOCK)
		INNER JOIN [dbo].[RequestDetail] B WITH(NOLOCK) ON [B].[RequestID] = [A].[RequestID]
		INNER JOIN [dbo].[MDRequestAction] C WITH(NOLOCK) ON C.[RequestActionID] = B.[RequestDetailActionID]
												AND C.[Name] = 'AddSupplierFlag'
		INNER JOIN [dbo].[MDRequestState] D WITH(NOLOCK) ON D.[RequestStateID] = B.[RequestStateID]
												AND D.[Name] <> 'Closed'
		WHERE 
			A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;

		-- Get All Flags --
		DELETE FROM A
		FROM [RequestGovEmployeeDepartment] A
		INNER JOIN [dbo].[RequestSupplierFlag] B WITH(NOLOCK) ON B.[RequestSupplierFlagID] = A.[RequestSupplierFlagID]
		INNER JOIN [dbo].[MDSubset] C WITH(NOLOCK) ON C.[SubsetID] = B.[SubsetID] 
										AND C.[Name] = 'Members/Directors'
		INNER JOIN [LinkRequestSupplierFlag] D WITH(NOLOCK) ON [D].[RequestSupplierFlagID] = [B].[RequestSupplierFlagID]
												AND D.[RequestDetailID] = @RequestDetailID;
		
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
