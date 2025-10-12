USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemInterfaceTrackingCIPCLastSuccess]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Gets the last succesfull record added to the CIPC tracking table
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemInterfaceTrackingCIPCLastSuccess]
(
	@LasSuccessful DateTime Output,
	@HasSuccess Bit Output
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @HasSuccess = 0;
	SET @LasSuccessful = DateAdd(day, -1, getdate());

    IF EXISTS (
		SELECT 1 FROM
		SystemInterfaceTrackingCIPC C
		INNER JOIN MDInterfaceTrackingStatus S
			ON C.InterfaceTrackingStatusID = S.InterfaceTrackingStatusID
		WHERE
			S.EventCode = 'STATUS_SUCCESSFUL'
	)
	BEGIN
		SET @HasSuccess = 1;
		SET @LasSuccessful = (
			SELECT top 1 EditDate FROM
			SystemInterfaceTrackingCIPC C
			INNER JOIN MDInterfaceTrackingStatus S
				ON C.InterfaceTrackingStatusID = S.InterfaceTrackingStatusID
			WHERE
				S.EventCode = 'STATUS_SUCCESSFUL'
			ORDER BY
				EditDate ASC
		)
	END
END

GO
