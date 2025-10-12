USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ClearMasterCommoditySubRecords]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified RequestCommodityGroup
-- =============================================
CREATE PROCEDURE [dbo].[ClearMasterCommoditySubRecords]
(
	@MasterCommodityID INT,
	@RecordsCleared BIT OUT
)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @ErrorMessage NVARCHAR(4000)
		   ,@ErrorSeverity INT
		   ,@ErrorState INT

	SET @RecordsCleared = 0

	BEGIN TRY
		-- Remove Commodity Groups
		DELETE FROM MasterCommodityGroupItem WHERE MasterCommodityGroupID IN (
			SELECT MasterCommodityGroupID
			FROM MasterCommodityGroup
			WHERE MasterCommodityID = @MasterCommodityID
		)

		DELETE FROM MasterCommodityGroup WHERE MasterCommodityID = @MasterCommodityID

		-- Remove Commodity Provinces
		DELETE FROM MasterCommodityProvince WHERE MasterCommodityID = @MasterCommodityID

		-- Remove Commodity Locations
		DELETE FROM MasterCommodityLocation WHERE MasterCommodityID = @MasterCommodityID

		SET @RecordsCleared = 1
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
