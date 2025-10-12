USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDInterfaceTrackingStatusDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDInterfaceTrackingStatusDetails]
(
	@InterfaceTrackingStatusID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		InterfaceTrackingStatusID,
		Name,
		Code,
		EventCode,
		IsActive,
		EffectiveDate
	FROM
		MDInterfaceTrackingStatus
	WHERE
		InterfaceTrackingStatusID = @InterfaceTrackingStatusID
END

GO
