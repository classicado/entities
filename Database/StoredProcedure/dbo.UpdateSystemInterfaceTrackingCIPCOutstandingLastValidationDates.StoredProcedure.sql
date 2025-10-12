USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateSystemInterfaceTrackingCIPCOutstandingLastValidationDates]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Updates the last validation date of all master cipc suppliers that did not come back from CIPC as changed
-- =============================================
CREATE PROCEDURE [dbo].[UpdateSystemInterfaceTrackingCIPCOutstandingLastValidationDates]
AS
BEGIN
	SET NOCOUNT ON;

	Update O
		SET O.LastValidationDate = getdate()
	FROM
		dbo.[MasterSupplierIdentification] A
		INNER JOIN [dbo].[MasterSupplierDetail] B
			ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
		INNER JOIN MDSupplierState SS
			ON SS.SupplierStateID = A.SupplierStateID
			AND SS.EventCode <> 'STATE_DELETED'
		INNER JOIN MDSupplierClassification SC
			ON SC.SupplierClassificationID = B.SupplierClassificationID
		INNER JOIN SystemInterfaceTrackingCIPC CIPC
			ON CIPC.SACompanyNumber = B.SACompanyNumber
		INNER JOIN MDInterfaceTrackingStatus S
			ON S.InterfaceTrackingStatusID = CIPC.InterfaceTrackingStatusID
			AND S.EventCode IN ('STATUS_NOT_VERIFIED')
		INNER JOIN LinkMasterSupplierOwnership LO
			ON LO.MasterSupplierID = A.MasterSupplierIdentificationID
		INNER JOIN MasterOwnership O
			ON O.MasterOwnershipID = LO.MasterOwnershipID
			AND o.IsActive = 1
	WHERE
		A.IsActive = 1
		AND SC.Code = '04' --CIPC Company

    Update B
		SET B.LastValidationDate = getdate()
	FROM
		dbo.[MasterSupplierIdentification] A
		INNER JOIN [dbo].[MasterSupplierDetail] B
			ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
		INNER JOIN MDSupplierState SS
			ON SS.SupplierStateID = A.SupplierStateID
			AND SS.EventCode <> 'STATE_DELETED'
		INNER JOIN MDSupplierClassification SC
			ON SC.SupplierClassificationID = B.SupplierClassificationID
		INNER JOIN SystemInterfaceTrackingCIPC CIPC
			ON CIPC.SACompanyNumber = B.SACompanyNumber
		INNER JOIN MDInterfaceTrackingStatus S
			ON S.InterfaceTrackingStatusID = CIPC.InterfaceTrackingStatusID
			AND S.EventCode IN ('STATUS_NOT_VERIFIED')
	WHERE
		A.IsActive = 1
		AND SC.Code = '04' --CIPC Company
END

GO
