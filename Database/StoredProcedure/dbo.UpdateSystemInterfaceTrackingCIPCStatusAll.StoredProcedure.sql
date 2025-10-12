USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateSystemInterfaceTrackingCIPCStatusAll]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[UpdateSystemInterfaceTrackingCIPCStatusAll]
(
	@InterfaceTrackingStatusID Int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	UPDATE CIPC
		SET CIPC.InterfaceTrackingStatusID = @InterfaceTrackingStatusID
	FROM
		SystemInterfaceTrackingCIPC CIPC
		INNER JOIN MDInterfaceTrackingStatus MD
			ON MD.InterfaceTrackingStatusID = CIPC.InterfaceTrackingStatusID
	WHERE
		MD.EventCode NOT IN ('STATUS_FAILED')
END

GO
