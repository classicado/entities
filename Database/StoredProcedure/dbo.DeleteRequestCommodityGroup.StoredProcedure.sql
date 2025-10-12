USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestCommodityGroup]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified RequestCommodityGroup
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestCommodityGroup]
(
	@RequestCommodityGroupID INT,
	@RequestCommodityID INT,
	@RequestCommodityGroupRemoved BIT OUT
)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @ErrorMessage NVARCHAR(4000)
		   ,@ErrorSeverity INT
		   ,@ErrorState INT

	SET @RequestCommodityGroupRemoved = 0

	BEGIN TRY
		IF @RequestCommodityID = 0 AND @RequestCommodityGroupID > 0
				BEGIN
					--First delete group items
					DELETE FROM RequestCommodityGroupItem WHERE RequestCommodityGroupID = @RequestCommodityGroupID

					--Delete commodity group record
					DELETE FROM RequestCommodityGroup WHERE RequestCommodityGroupID = @RequestCommodityGroupID       	
				END
			ELSE
				BEGIN
					--First delete group items
					DELETE FROM RequestCommodityGroupItem WHERE RequestCommodityGroupID IN (SELECT RequestCommodityGroupID FROM RequestCommodityGroup WHERE RequestCommodityID = @RequestCommodityID)

					--Delete commodity group record
					DELETE FROM RequestCommodityGroup WHERE RequestCommodityID = @RequestCommodityID      	
				END

			SET @RequestCommodityGroupRemoved = 1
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
