USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestCommodityLocation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified RequestCommodityGroup
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestCommodityLocation]
(
	@RequestCommodityID int,
	@DistrictID int,
	@RequestCommodityLocationRemoved bit Output
)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @ErrorMessage NVARCHAR(4000)
		   ,@ErrorSeverity INT
		   ,@ErrorState INT

	SET @RequestCommodityLocationRemoved = 0

	BEGIN TRY
			--First delete group items
		DELETE FROM RequestCommodityLocation WHERE RequestCommodityLocationID IN (
			SELECT RequestCommodityLocationID
			FROM RequestCommodityLocation
			WHERE RequestCommodityID = @RequestCommodityID AND DistrictID = @DistrictID
		)

		SET @RequestCommodityLocationRemoved = 1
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
