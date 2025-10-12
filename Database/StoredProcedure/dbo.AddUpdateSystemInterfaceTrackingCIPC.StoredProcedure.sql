USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSystemInterfaceTrackingCIPC]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Adds or updates a SystemInterfaceTrackingCIPC
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSystemInterfaceTrackingCIPC]
(
	@SystemInterfaceTrackingCIPCID Int,
	@InterfaceTrackingStatusID Int,
	@SACompanyNumber Varchar(50),
	@CreatedDate DateTime,
	@EditDate Datetime,
	@SystemInterfaceTrackingCIPCIDOut Int Output
)
AS
BEGIN
	SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM SystemInterfaceTrackingCIPC WHERE  SACompanyNumber = @SACompanyNumber)
	BEGIN
		INSERT INTO SystemInterfaceTrackingCIPC
		(
			InterfaceTrackingStatusID,
			SACompanyNumber,
			CreatedDate,
			EditDate
		)
		VALUES
		(
			@InterfaceTrackingStatusID,
			@SACompanyNumber,
			@CreatedDate,
			@EditDate
		)

		SET @SystemInterfaceTrackingCIPCIDOut = Scope_Identity()
	END ELSE
	BEGIN
		DECLARE @NewEventCode Varchar(500) = (SELECT TOP 1 EventCode FROM MDInterfaceTrackingStatus WHERE InterfaceTrackingStatusID = @InterfaceTrackingStatusID)

		IF(@NewEventCode = 'STATUS_NEW' OR @NewEventCode = 'STATUS_PENDING')
		BEGIN
			UPDATE SystemInterfaceTrackingCIPC
				SET
					InterfaceTrackingStatusID = @InterfaceTrackingStatusID,
					EditDate = @EditDate
			WHERE
				SACompanyNumber = @SACompanyNumber
		END ELSE
		BEGIN
			UPDATE CIPC
				SET
					InterfaceTrackingStatusID = @InterfaceTrackingStatusID,
					EditDate = @EditDate
			FROM
				SystemInterfaceTrackingCIPC CIPC
				INNER JOIN MDInterfaceTrackingStatus S
					ON S.InterfaceTrackingStatusID = CIPC.InterfaceTrackingStatusID
			WHERE
				SACompanyNumber = @SACompanyNumber
				AND (
						@NewEventCode = 'STATUS_FAILED'
						OR
						(@NewEventCode = 'STATUS_SUCCESSFUL' AND S.EventCode <> 'STATUS_FAILED')
					)
		END

		SET @SystemInterfaceTrackingCIPCIDOut = (SELECT top 1 SystemInterfaceTrackingCIPCID FROM SystemInterfaceTrackingCIPC WHERE  SACompanyNumber = @SACompanyNumber)
	END
END

GO
