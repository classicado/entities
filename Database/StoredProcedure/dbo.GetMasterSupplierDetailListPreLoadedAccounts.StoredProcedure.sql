USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierDetailListPreLoadedAccounts]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Gets the details based on either the IDNumber or OoS number
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierDetailListPreLoadedAccounts]
(
	@IDNumber Varchar(60),
	@OoSIDNumber Varchar(60)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    CREATE TABLE #MasterSuppliers
	(
		MasterSupplierDetailID Int Not Null,
		MasterSupplierIdentificationID Int Not NUll
	)

	--Normal suppliers
	INSERT INTO #MasterSuppliers (MasterSupplierDetailID, MasterSupplierIdentificationID)
	SELECT
		SD.MasterSupplierDetailID,
		SD.MasterSupplierIdentificationID
	FROM
		MasterSupplierDetail SD
		INNER JOIN MDSupplierClassification SC
			ON SC.SupplierClassificationID = SD.SupplierClassificationID
		INNER JOIN MasterSupplierIdentification SI
			ON SI.MasterSupplierIdentificationID = SD.MasterSupplierIdentificationID
		INNER JOIN MDSupplierState S
			ON S.SupplierStateID = SI.SupplierStateID
	WHERE
		(SC.Code <> '06' AND SC.Code <> '05')
		AND @IDNumber <> ''
		AND @IDNumber is not null
		AND (
			(SD.ForeignCompanyRegistrationNumber = @IDNumber AND SC.Code = '02')
			OR
			(SD.ForeignIDNumber = @IDNumber AND SC.Code = '01')
			OR
			(SD.ForeignPassportNumber = @IDNumber AND SC.Code = '01')
			OR
			(SD.ForeignTrustRegistrationNumber = @IDNumber AND SC.Code = '03')
			OR
			(SD.NonProfitOrganisationNumber = @IDNumber AND SC.Code = '08')
			OR
			(SD.NonProfitOrganisationNumber = @IDNumber AND SC.Code = '04')
			OR
			(SD.SACompanyNumber = @IDNumber AND SC.Code = '04')
			OR
			(SD.SAIDNumber = @IDNumber AND SC.Code = '01')
			OR
			(SD.SATrustRegistrationNumber = @IDNumber AND SC.Code = '03')
		)
		AND SI.IsActive = 1
		AND S.EventCode <> 'STATE_DELETED'

	--OoS type suppliers
	INSERT INTO #MasterSuppliers (MasterSupplierDetailID, MasterSupplierIdentificationID)
	SELECT
		SD.MasterSupplierDetailID,
		SD.MasterSupplierIdentificationID
	FROM
		MasterSupplierDetail SD
		INNER JOIN MDSupplierClassification SC
			ON SC.SupplierClassificationID = SD.SupplierClassificationID
		INNER JOIN MDGovernmentType GT
			ON GT.GovernmentTypeID = SD.GovernmentTypeID
		INNER JOIN MasterSupplierIdentification SI
			ON SI.MasterSupplierIdentificationID = SD.MasterSupplierIdentificationID
		INNER JOIN MDSupplierState S
			ON S.SupplierStateID = SI.SupplierStateID
	WHERE
		(SC.Code = '06' OR SC.Code = '05')
		AND GT.OoSIDNumber = @OoSIDNumber
		AND @OoSIDNumber <> ''
		AND @OoSIDNumber is not null
		AND SD.MasterSupplierDetailID NOT IN (SELECT MasterSupplierDetailID FROM #MasterSuppliers)
		AND SI.IsActive = 1
		AND S.EventCode <> 'STATE_DELETED'

	select * from #MasterSuppliers
	drop table #MasterSuppliers
END
GO
