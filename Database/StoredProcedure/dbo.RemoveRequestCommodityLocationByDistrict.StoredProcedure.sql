USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RemoveRequestCommodityLocationByDistrict]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified RequestCommodityGroup
-- =============================================
CREATE PROCEDURE [dbo].[RemoveRequestCommodityLocationByDistrict]
(
	@RequestCommodityID int,
	@DistrictID int
)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @ErrorMessage NVARCHAR(4000)
		   ,@ErrorSeverity INT
		   ,@ErrorState INT

	BEGIN TRY
		BEGIN TRANSACTION;

			--First delete group items
		DELETE FROM RequestCommodityLocation WHERE RequestCommodityLocationID IN (
			SELECT rcl.RequestCommodityLocationID
			FROM RequestCommodityLocation rcl WITH (NOLOCK)
			JOIN MDWard w WITH (NOLOCK) ON w.WardID = rcl.WardID
			JOIN MDSuburb s WITH (NOLOCK) ON s.SuburbID = w.SuburbID
			JOIN MDCity mdc WITH (NOLOCK) ON mdc.CityID = s.CityID
			JOIN MDMunicipality m WITH (NOLOCK) ON m.MunicipalityID = mdc.MunicipalityID
			JOIN MDDistrict d WITH (NOLOCK) ON d.DistrictID = m.DistrictID
			WHERE rcl.RequestCommodityID = @RequestCommodityID AND d.DistrictID = @DistrictID);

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
