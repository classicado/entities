USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAllCIPCNumbersRegistered]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Gets a unique list of CIPC company numbers registerd on the CSD
-- =============================================
CREATE PROCEDURE [dbo].[GetAllCIPCNumbersRegistered]
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SELECT DISTINCT
		B.SACompanyNumber
	FROM
		dbo.[MasterSupplierIdentification] A
		INNER JOIN [dbo].[MasterSupplierDetail] B
			ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
		INNER JOIN MDSupplierState SS
			ON SS.SupplierStateID = A.SupplierStateID
			AND SS.EventCode <> 'STATE_DELETED'
		INNER JOIN MDSupplierClassification SC
			ON SC.SupplierClassificationID = B.SupplierClassificationID
	WHERE
		A.IsActive = 1
		AND SC.Code = '04' --CIPC Company
END

GO
