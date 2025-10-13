USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestTaxStatus]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date: 2016-07-07
-- Description:	Remove a tax status record from RequestTaxStatus
-- Usage:		EXEC dbo.[DeleteRequestTaxStatus] 24,47
-- =============================================

CREATE PROCEDURE [dbo].[DeleteRequestTaxStatus] 
	@RequestTaxID INT,
	@RequestTaxStatusID INT
AS
BEGIN
	SET NOCOUNT ON;

	BEGIN TRY
			BEGIN TRANSACTION;

			UPDATE 
				RequestTax
			SET 
				IncomeTaxStatusID = CASE WHEN rt.IncomeTaxStatusID = @RequestTaxStatusID THEN
										NULL
									ELSE
										rt.IncomeTaxStatusID
									END,
				PAYEStatusID = CASE WHEN rt.PAYEStatusID = @RequestTaxStatusID THEN
										NULL
									ELSE
										rt.PAYEStatusID
									END,
				VATStatusID = CASE WHEN rt.VATStatusID = @RequestTaxStatusID THEN
										NULL
									ELSE
										rt.VATStatusID
									END
			FROM 
				RequestTax rt
			WHERE 
				RequestTaxID = @RequestTaxID


			DELETE 	
				RequestTaxStatus
			WHERE 
				RequestTaxStatusID = @RequestTaxStatusID

			COMMIT TRANSACTION;
	 END TRY
     BEGIN CATCH
			ROLLBACK TRANSACTION;
	 RETURN;
        END CATCH
END
GO
