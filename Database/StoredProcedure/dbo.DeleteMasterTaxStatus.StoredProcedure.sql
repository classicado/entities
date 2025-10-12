USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterTaxStatus]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date: 2016-07-07
-- Description:	Remove a tax status record from MasterTaxStatus
-- Usage:		EXEC dbo.[DeleteMasterTaxStatus] 24,47
-- =============================================

CREATE PROCEDURE [dbo].[DeleteMasterTaxStatus] 
	@MasterTaxID INT,
	@MasterTaxStatusID INT
AS
BEGIN
	SET NOCOUNT ON;

	BEGIN TRY
			BEGIN TRANSACTION;

			UPDATE 
				MasterTax
			SET 
				IncomeTaxStatusID = CASE WHEN rt.IncomeTaxStatusID = @MasterTaxStatusID THEN
										NULL
									ELSE
										rt.IncomeTaxStatusID
									END,
				PAYEStatusID = CASE WHEN rt.PAYEStatusID = @MasterTaxStatusID THEN
										NULL
									ELSE
										rt.PAYEStatusID
									END,
				VATStatusID = CASE WHEN rt.VATStatusID = @MasterTaxStatusID THEN
										NULL
									ELSE
										rt.VATStatusID
									END
			FROM 
				MasterTax rt
			WHERE 
				MasterTaxID = @MasterTaxID


			DELETE 	
				MasterTaxStatus
			WHERE 
				MasterTaxStatusID = @MasterTaxStatusID

			COMMIT TRANSACTION;
	 END TRY
     BEGIN CATCH
			ROLLBACK TRANSACTION;
	 RETURN;
        END CATCH
END
GO
