USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTDataMigrationExtractRequest]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 22 Jan 2016
-- Description:	exec [dbo].[RPTDataMigrationExtract] 1
-- =============================================
CREATE PROCEDURE [dbo].[RPTDataMigrationExtractRequest]
@IncludeTax int

AS
BEGIN
				SET transaction isolation level read uncommitted;


BEGIN


SELECT Distinct
	ISNULL(SI.SupplierNumber, '') AS SupplierNumber,
	SI.SupplierRequestNumber,
	SD.LegalName,
	SD.TradingName,
	SD.SACompanyNumber,
	SD.SAIDNumber,
	SD.ForeignIDNumber,
	SD.ForeignPassportNumber,
	SD.ForeignCompanyRegistrationNumber,
	C.Name AS Country,
	P.Name AS Province,
	IC.Name AS IndustryClassification,
	SD.CreatedDate,
	MC.CellphoneNumber,
	MC.TelephoneNumber,
	MC.EmailAddress,
	MC.Name,
	MC.Surname,
	(SELECT SUBSTRING((
		SELECT
			', ' + CommS.Name AS [text()] 
		FROM
			LinkRequestSupplierCommodity LMSC WITH (NOLOCK)
			INNER JOIN RequestCommodity MComm WITH (NOLOCK)
				ON MComm.RequestCommodityID = LMSC.RequestCommodityID
			INNER JOIN RequestCommodityGroup MCommG WITH (NOLOCK)
				ON MCommG.RequestCommodityID = MComm.RequestCommodityID
			INNER JOIN MDCommoditySegment CommS WITH (NOLOCK)
				ON CommS.CommoditySegmentID = MCommG.SegmentID
		WHERE
			LMSC.RequestSupplierIdentificationID = SI.RequestSupplierIdentificationID
		FOR XML PATH('')
	), 3, 8000)) AS CommoditySegments,
						(
			Select TOP 1 CASE WHEN a.IncomeTaxNumber = '' THEN NULL ELSE a.IncomeTaxNumber END AS IncomeTaxNumber
				 from RequestTax a WITH (NOLOCK)
				 inner join LinkRequestSupplierTax b WITH (NOLOCK)
				 on b.RequestTaxID = a.RequestTaxID
				 AND b.RequestSupplierIdentificationID = si.RequestSupplierIdentificationID
				 AND @IncludeTax = 1
			
			) AS IncomeTaxNumber,
			(
			Select TOP 1 CASE WHEN a.PAYENumber = '' THEN NULL ELSE a.PAYENumber END AS PAYENumber
				 from RequestTax a WITH (NOLOCK)
				 inner join LinkRequestSupplierTax b WITH (NOLOCK)
				 on b.RequestTaxID = a.RequestTaxID
				 AND b.RequestSupplierIdentificationID = si.RequestSupplierIdentificationID
				 AND @IncludeTax = 1
			
			) AS PAYENumber,
			(
			Select  TOP 1  CASE WHEN a.VATNumber = '' THEN NULL ELSE a.VATNumber END AS VATNumber
				 from RequestTax a WITH (NOLOCK)
				 inner join LinkRequestSupplierTax b WITH (NOLOCK)
				 on b.RequestTaxID = a.RequestTaxID
				 AND b.RequestSupplierIdentificationID = si.RequestSupplierIdentificationID
				 AND @IncludeTax = 1
			
			) AS VATNumber
FROM
	RequestSupplierIdentification SI WITH (NOLOCK)
	INNER JOIN RequestSupplierDetail SD WITH (NOLOCK)
		ON SI.RequestSupplierIdentificationID = SD.RequestSupplierIdentificationID
	INNER JOIN LinkRequestSupplier LRS WITH (NOLOCK)
		ON LRS.RequestSupplierIdentificationID = SI.RequestSupplierIdentificationID
	INNER JOIN Request R WITH (NOLOCK)
		ON R.RequestID = LRS.RequestID
		AND R.RequestStateID = 1 
	LEFT JOIN LinkRequestSupplierAddress LMA WITH (NOLOCK)
		ON LMA.RequestSupplierIdentificationID = SD.RequestSupplierIdentificationID
	LEFT JOIN RequestAddress MA WITH (NOLOCK)
		ON MA.RequestAddressID = LMA.RequestAddressID
		AND MA.IsPreferred = 1
	LEFT JOIN LinkRequestSupplierContact LMC WITH (NOLOCK)
		ON LMC.RequestSupplierIdentificationID = SI.RequestSupplierIdentificationID
	LEFT JOIN RequestContact MC WITH (NOLOCK)
		ON MC.MasterContactID = LMC.RequestContactID
		AND MC.IsPreferred = 1
	LEFT JOIN MDProvince P WITH (NOLOCK)
		ON P.ProvinceID = MA.ProvinceID
	LEFT JOIN MDCountry C WITH (NOLOCK)
		ON C.CountryID = MA.CountryID
	LEFT JOIN MDIndustryClassification IC  WITH (NOLOCK)
		ON IC.IndustryClassificationID = SD.IndustryClassificationID
ORDER BY
	SD.LegalName


		END


 END
GO
