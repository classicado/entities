USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckSupplierExists]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

--=============================================
-- Author:		Jemaine Shezi
-- Description:	Checks if a supplier exists as a Master Supplier or a Requested Supplier
-- =============================================
CREATE PROCEDURE [dbo].[CheckSupplierExists]
(
	@searchParam VARCHAR(500)
)
AS
BEGIN
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	--print @searchParam
	IF (@searchParam <> '' AND @searchParam IS NOT NULL AND @searchParam not like '%[%]%')
	BEGIN
			DECLARE @SN BIT=0
			DECLARE @SRN BIT=0
			DECLARE @CIPC BIT=0
			DECLARE @SAID BIT=0

			SELECT @SN = PATINDEX('[M][A-Z][A-Z][A-Z][0-9][0-9][0-9][0-9][0-9][0-9][0-9]', ltrim(rtrim(@searchParam)))
			SELECT @SRN = PATINDEX('[R][A][A][A][0-9][0-9][0-9][0-9][0-9][0-9][0-9]', ltrim(rtrim(@searchParam)))
				IF @SRN = 0 ( SELECT @SRN = PATINDEX('[R][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]', ltrim(rtrim(@searchParam))) )
			SELECT @CIPC = PATINDEX('[0-9][0-9][0-9][0-9]/[0-9][0-9][0-9][0-9][0-9][0-9]/[0-9][0-9]', ltrim(rtrim(@searchParam)))
			SELECT @SAID = PATINDEX('[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]', ltrim(rtrim(@searchParam)))

			SELECT top 1000
				msi.MasterSupplierIdentificationID SupplierIdentificationID,
				msd.LegalName,
				msd.TradingName,
				msi.SupplierNumber,
				'' [SupplierRequestNumber],
				CAST(msi.SupplierRegistrationSecurityNumber AS Varchar(500)) [SecurityCode],
				'' [ImportedFrom],
				ISNULL(msi.IsActive, 0) IsActive,
				msi.SupplierNumber [SupplierNumbCombined],
				msd.SACompanyNumber [CompanyNumber],
				SS.SupplierStateID,
				SS.EventCode SupplierStateEventCode
			FROM 
				[MasterSupplierIdentification] msi WITH(NOLOCK)
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID
				INNER JOIN [MasterSupplierDetail] msd WITH(NOLOCK) ON msd.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
			WHERE
				(msd.LegalName LIKE '%' + @searchParam + '%' AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
				OR (msd.TradingName LIKE '%' + @searchParam + '%' AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
				OR (msi.SupplierNumber = @searchParam AND @SN=1)
				OR (msd.SAIDNumber = @searchParam AND @SAID=1)
				OR (msd.SACompanyNumber = @searchParam AND @CIPC=1)
				
				OR (msd.ForeignIDNumber = @searchParam AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
				OR (msd.ForeignPassportNumber = @searchParam AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
				OR (msd.WorkPermitNumber = @searchParam AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
				OR (msd.ForeignCompanyRegistrationNumber = @searchParam AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
				OR (msd.SATrustRegistrationNumber = @searchParam AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
				OR (msd.ForeignTrustRegistrationNumber = @searchParam AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )

			--UNION

			--SELECT top 50
			--	rsi.MasterSupplierIdentificationID SupplierIdentificationID,
			--	rsd.LegalName,
			--	rsd.TradingName,
			--	'' [SupplierNumber],
			--	rsi.SupplierRequestNumber,
			--	'' [SecurityCode],
			--	CASE WHEN rsi.ImportedFrom IS NULL THEN 'Self Registered'
			--	ELSE 'Data Converted'
			--	END [ImportedFrom],
			--	ISNULL(rsi.IsActive, 0) AS IsActive,
			--	rsi.SupplierRequestNumber [SupplierNumbCombined],
			--	rsd.SACompanyNumber [CompanyNumber],
			--	SS.SupplierStateID,
			--	SS.EventCode SupplierStateEventCode
			--FROM 
			--	[RequestSupplierIdentification] rsi WITH(NOLOCK) 
			--	INNER JOIN [RequestSupplierDetail] rsd WITH(NOLOCK) 
			--		ON rsd.[RequestSupplierIdentificationID] = rsi.[RequestSupplierIdentificationID]
			--	INNER JOIN LinkRequestSupplier LRS WITH(NOLOCK)
			--		ON LRS.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
			--	INNER JOIN Request R WITH(NOLOCK)
			--		ON R.RequestID = LRS.RequestID
			--	INNER JOIN MDRequestState RS WITH(NOLOCK)
			--		ON R.RequestStateID = RS.RequestStateID
			--		AND RS.Name <> 'Closed'
			--	INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = rsi.SupplierStateID
			--	LEFT JOIN [MasterSupplierIdentification] msi WITH(NOLOCK) ON msi.[MasterSupplierIdentificationID] = rsi.[MasterSupplierIdentificationID]
			--WHERE
			--	(
			--		(rsd.LegalName LIKE '%' + @searchParam + '%' AND @LegalTrading=1 AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
			--		OR (rsd.TradingName LIKE '%' + @searchParam + '%' AND @LegalTrading=1 AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
			--		OR (rsi.SupplierNumber = @searchParam AND @SN=1)
			--		OR (rsi.SupplierRequestNumber = @searchParam AND @SRN=1)
			--		OR (rsd.SAIDNumber = @searchParam  AND @SAID=1)
			--		OR (rsd.ForeignIDNumber = @searchParam  AND @LegalTrading=0 AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
			--		OR (rsd.ForeignPassportNumber = @searchParam  AND @LegalTrading=0 AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
			--		OR (rsd.WorkPermitNumber = @searchParam  AND @LegalTrading=0 AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
			--		OR (rsd.SACompanyNumber = @searchParam AND @CIPC=1)
			--		OR (rsd.ForeignCompanyRegistrationNumber = @searchParam  AND @LegalTrading=0 AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
			--		------OR rsd.InternationalSecuritiesIdentificationNumber = @searchParam
			--		OR (rsd.SATrustRegistrationNumber = @searchParam  AND @LegalTrading=0 AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
			--		OR (rsd.ForeignTrustRegistrationNumber = @searchParam  AND @LegalTrading=0 AND @SN=0 AND @SAID=0 AND @SRN=0 AND @CIPC=0 )
			--	)
			--	AND rsd.[MasterSupplierDetailID] = 0
			--order by LegalName
			option (recompile)
	END
END
GO
