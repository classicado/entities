USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckSupplierExists1]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Jemaine Shezi
-- Description:	Checks if a supplier exists as a Master Supplier or a Requested Supplier
-- =============================================
CREATE PROCEDURE [dbo].[CheckSupplierExists1]
(
	@searchParam VARCHAR(500)
)
AS
BEGIN
	IF (@searchParam <> '' OR @searchParam IS NOT NULL)
	BEGIN

			SELECT top 2500
				msi.MasterSupplierIdentificationID,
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
				SS.EventCode
			FROM 
				[MasterSupplierIdentification] msi WITH(NOLOCK)
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID
				INNER JOIN [MasterSupplierDetail] msd WITH(NOLOCK) ON msd.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
			WHERE
				(msd.LegalName LIKE '%' + @searchParam + '%'
				OR msd.TradingName LIKE '%' + @searchParam + '%'
				OR msi.SupplierNumber = @searchParam
				OR msd.SAIDNumber = @searchParam
				OR msd.ForeignIDNumber = @searchParam
				OR msd.ForeignPassportNumber = @searchParam
				OR msd.WorkPermitNumber = @searchParam
				OR msd.SACompanyNumber = @searchParam
				OR msd.ForeignCompanyRegistrationNumber = @searchParam
				--OR msd.InternationalSecuritiesIdentificationNumber = @searchParam
				OR msd.SATrustRegistrationNumber = @searchParam
				OR msd.ForeignTrustRegistrationNumber = @searchParam)

			UNION

			SELECT top 2500
				rsi.MasterSupplierIdentificationID,
				rsd.LegalName,
				rsd.TradingName,
				'' [SupplierNumber],
				rsi.SupplierRequestNumber,
				'' [SecurityCode],
				CASE WHEN rsi.ImportedFrom IS NULL THEN 'Self Registered'
				ELSE 'Data Converted'
				END [ImportedFrom],
				ISNULL(rsi.IsActive, 0) AS IsActive,
				rsi.SupplierRequestNumber [SupplierNumbCombined],
				rsd.SACompanyNumber [CompanyNumber],
				SS.SupplierStateID,
				SS.EventCode
			FROM 
				[RequestSupplierIdentification] rsi WITH(NOLOCK) 
				INNER JOIN [RequestSupplierDetail] rsd WITH(NOLOCK) 
					ON rsd.[RequestSupplierIdentificationID] = rsi.[RequestSupplierIdentificationID]
				INNER JOIN LinkRequestSupplier LRS WITH(NOLOCK)
					ON LRS.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
				INNER JOIN Request R WITH(NOLOCK)
					ON R.RequestID = LRS.RequestID
				INNER JOIN MDRequestState RS WITH(NOLOCK)
					ON R.RequestStateID = RS.RequestStateID
					AND RS.Name <> 'Closed'
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = rsi.SupplierStateID
				LEFT JOIN [MasterSupplierIdentification] msi WITH(NOLOCK) ON msi.[MasterSupplierIdentificationID] = rsi.[MasterSupplierIdentificationID]
			WHERE
				(rsd.LegalName LIKE '%' + @searchParam + '%'
				OR rsd.TradingName LIKE '%' + @searchParam + '%'
				OR rsi.SupplierNumber = @searchParam
				OR rsi.SupplierRequestNumber = @searchParam
				OR rsd.SAIDNumber = @searchParam
				OR rsd.ForeignIDNumber = @searchParam
				OR rsd.ForeignPassportNumber = @searchParam
				OR rsd.WorkPermitNumber = @searchParam
				OR rsd.SACompanyNumber = @searchParam
				OR rsd.ForeignCompanyRegistrationNumber = @searchParam
				--OR rsd.InternationalSecuritiesIdentificationNumber = @searchParam
				OR rsd.SATrustRegistrationNumber = @searchParam
				OR rsd.ForeignTrustRegistrationNumber = @searchParam)
				AND rsd.[MasterSupplierDetailID] = 0
			order by LegalName

	END
END
GO
