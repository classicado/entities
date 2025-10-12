USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckSystemRequirementsIndicatorIsCIPC]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 20160203
-- Description:	Check if a supplier is a CIPC company
-- =============================================
CREATE PROCEDURE [dbo].[CheckSystemRequirementsIndicatorIsCIPC] 
(
	@RequestSupplierIdentificationID int,
	@MasterSupplierIdentificationID Int,
	@IsCIPC Bit Output
)
AS
BEGIN
	SET NOCOUNT ON;
	SET Transaction isolation level read uncommitted;

	SET @IsCIPC = 0

	IF (@RequestSupplierIdentificationID > 0)
	BEGIN
		IF EXISTS(
			SELECT
				1
			FROM
				RequestSupplierIdentification RSI
				INNER JOIN RequestSupplierDetail RSD
					ON RSD.RequestSupplierIdentificationID = RSI.RequestSupplierIdentificationID
				INNER JOIN [dbo].[LinkIndicator] A
					ON A.[SupplierClassificationID] = RSD.SupplierClassificationID
					AND A.[SupplierSubClassificationID] = RSD.SupplierSubClassificationID
					AND A.[GovernmentTypeID] = RSD.GovernmentTypeID
				INNER JOIN [dbo].[SystemRequirementsIndicator] B 
					ON B.[LinkIndicatorID] = A.[LinkIndicatorID]
			WHERE
				B.CIPCSuffix != ''
				AND RSI.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
				AND A.[IsActive] = 1
		)
		BEGIN
			SET @IsCIPC = 1
		END
	END ELSE IF (@MasterSupplierIdentificationID > 0)
	BEGIN
		IF EXISTS(
			SELECT
				1
			FROM
				MasterSupplierIdentification RSI
				INNER JOIN MasterSupplierDetail RSD
					ON RSD.MasterSupplierIdentificationID = RSI.MasterSupplierIdentificationID
				INNER JOIN [dbo].[LinkIndicator] A
					ON A.[SupplierClassificationID] = RSD.SupplierClassificationID
					AND A.[SupplierSubClassificationID] = RSD.SupplierSubClassificationID
					AND A.[GovernmentTypeID] = RSD.GovernmentTypeID
				INNER JOIN [dbo].[SystemRequirementsIndicator] B 
					ON B.[LinkIndicatorID] = A.[LinkIndicatorID]
			WHERE
				B.CIPCSuffix != ''
				AND RSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
				AND A.[IsActive] = 1
		)
		BEGIN
			SET @IsCIPC = 1
		END
	END
END

GO
