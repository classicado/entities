USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SupportGetSuppliers]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-10-26
-- Description:	Get Suppliers for linked user for support tool
-- Usage:		EXEC dbo.[SupportGetSuppliers] 9781
-- =============================================
CREATE PROCEDURE [dbo].[SupportGetSuppliers]
	@UserID INT
AS
BEGIN
	SET NOCOUNT ON;

    SELECT
		 B.[MasterSupplierIdentificationID] [SupplierIdentificationID]
		,B.[SupplierNumber] [SupplierNumber]
		,ISNULL(C.[LegalName], '') [LegalName]
		,ISNULL(C.[TradingName], '') [TradingName]
		,CASE WHEN COALESCE(G.[IDTypeID], 0) = 0
					THEN (SELECT
						CASE WHEN M.[IDTypeID] = 1 THEN N.[SAIDNumber]
								WHEN M.[IDTypeID] = 2 THEN N.[ForeignIDNumber]
								WHEN M.[IDTypeID] = 3
								THEN N.[ForeignPassportNumber]
								WHEN M.[IDTypeID] = 4 THEN N.[SACompanyNumber]
								WHEN M.[IDTypeID] = 5
								THEN N.[ForeignCompanyRegistrationNumber]
								WHEN M.[IDTypeID] = 6
								THEN N.[InternationalSecuritiesIdentificationNumber]
								WHEN M.[IDTypeID] = 7
								THEN N.[SATrustRegistrationNumber]
								WHEN M.[IDTypeID] = 8
								THEN N.[ForeignTrustRegistrationNumber]
								WHEN M.[IDTypeID] = 9
								THEN N.[AccountingOfficerInternalIdentificationNumber]
								WHEN ISNULL(M.[IDTypeID], 0) = 0
								THEN CASE WHEN COALESCE(N.[ForeignIDNumber], '') = ''
										THEN COALESCE(N.[ForeignPassportNumber],
														'')
										ELSE COALESCE(N.[ForeignIDNumber], '')
									END
						END
						FROM
						[dbo].[MasterSupplierDetail] N WITH(NOLOCK)
						LEFT JOIN [dbo].[MDIDType] M WITH (NOLOCK) ON M.[IDTypeID] = N.[IDTypeID]
						WHERE
						[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						)
					ELSE CASE WHEN G.[IDTypeID] = 1 THEN C.[SAIDNumber]
							WHEN G.[IDTypeID] = 2 THEN C.[ForeignIDNumber]
							WHEN G.[IDTypeID] = 3
							THEN C.[ForeignPassportNumber]
							WHEN G.[IDTypeID] = 4 THEN C.[SACompanyNumber]
							WHEN G.[IDTypeID] = 5
							THEN C.[ForeignCompanyRegistrationNumber]
							WHEN G.[IDTypeID] = 6
							THEN C.[InternationalSecuritiesIdentificationNumber]
							WHEN G.[IDTypeID] = 7
							THEN C.[SATrustRegistrationNumber]
							WHEN G.[IDTypeID] = 8
							THEN C.[ForeignTrustRegistrationNumber]
							WHEN G.[IDTypeID] = 9
							THEN C.[AccountingOfficerInternalIdentificationNumber]
							WHEN ISNULL(G.[IDTypeID], 0) = 0
							THEN CASE WHEN COALESCE(C.[ForeignIDNumber], '') = ''
										THEN COALESCE(C.[ForeignPassportNumber],
													'')
										ELSE COALESCE(C.[ForeignIDNumber], '')
								END
						END
			END [CompanyNumber]
	FROM [dbo].[LinkMasterSupplierUser] A WITH(NOLOCK)
	INNER JOIN (SELECT [MasterSupplierIdentificationID], [SupplierNumber] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK)) B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MasterSupplierDetail] C WITH(NOLOCK) ON C.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[MDIDType] G WITH (NOLOCK) ON G.[IDTypeID] = C.[IDTypeID]
	WHERE 
		A.[RoleID] IN (3, 4) --Supplier association main role & Supplier association secondary role
	AND A.[IsActive] = 1 --Active
	AND A.[UserID] = @UserID
	UNION
	SELECT
		 B.[RequestSupplierIdentificationID] [SupplierIdentificationID]
		,B.[SupplierRequestNumber] [SupplierNumber]
		,ISNULL(C.[LegalName], '') [LegalName]
		,ISNULL(C.[TradingName], '') [TradingName]
		,CASE WHEN COALESCE(G.[IDTypeID], 0) = 0
					THEN (SELECT
						CASE WHEN M.[IDTypeID] = 1 THEN N.[SAIDNumber]
								WHEN M.[IDTypeID] = 2 THEN N.[ForeignIDNumber]
								WHEN M.[IDTypeID] = 3
								THEN N.[ForeignPassportNumber]
								WHEN M.[IDTypeID] = 4 THEN N.[SACompanyNumber]
								WHEN M.[IDTypeID] = 5
								THEN N.[ForeignCompanyRegistrationNumber]
								WHEN M.[IDTypeID] = 6
								THEN N.[InternationalSecuritiesIdentificationNumber]
								WHEN M.[IDTypeID] = 7
								THEN N.[SATrustRegistrationNumber]
								WHEN M.[IDTypeID] = 8
								THEN N.[ForeignTrustRegistrationNumber]
								WHEN M.[IDTypeID] = 9
								THEN N.[AccountingOfficerInternalIdentificationNumber]
								WHEN ISNULL(M.[IDTypeID], 0) = 0
								THEN CASE WHEN COALESCE(N.[ForeignIDNumber], '') = ''
										THEN COALESCE(N.[ForeignPassportNumber],
														'')
										ELSE COALESCE(N.[ForeignIDNumber], '')
									END
						END
						FROM
						[dbo].[RequestSupplierDetail] N WITH(NOLOCK)
						LEFT JOIN [dbo].[MDIDType] M WITH (NOLOCK) ON M.[IDTypeID] = N.[IDTypeID]
						WHERE
						[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
						)
					ELSE CASE WHEN G.[IDTypeID] = 1 THEN C.[SAIDNumber]
							WHEN G.[IDTypeID] = 2 THEN C.[ForeignIDNumber]
							WHEN G.[IDTypeID] = 3
							THEN C.[ForeignPassportNumber]
							WHEN G.[IDTypeID] = 4 THEN C.[SACompanyNumber]
							WHEN G.[IDTypeID] = 5
							THEN C.[ForeignCompanyRegistrationNumber]
							WHEN G.[IDTypeID] = 6
							THEN C.[InternationalSecuritiesIdentificationNumber]
							WHEN G.[IDTypeID] = 7
							THEN C.[SATrustRegistrationNumber]
							WHEN G.[IDTypeID] = 8
							THEN C.[ForeignTrustRegistrationNumber]
							WHEN G.[IDTypeID] = 9
							THEN C.[AccountingOfficerInternalIdentificationNumber]
							WHEN ISNULL(G.[IDTypeID], 0) = 0
							THEN CASE WHEN COALESCE(C.[ForeignIDNumber], '') = ''
										THEN COALESCE(C.[ForeignPassportNumber],
													'')
										ELSE COALESCE(C.[ForeignIDNumber], '')
								END
						END
			END [CompanyNumber]
	FROM [dbo].[LinkRequestSupplierUser] A WITH(NOLOCK)
	INNER JOIN [dbo].[RequestSupplierIdentification] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID] AND [MasterSupplierIdentificationID] = 0
	INNER JOIN [dbo].[RequestSupplierDetail] C WITH(NOLOCK) ON C.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
	INNER JOIN [dbo].[MDIDType] G WITH (NOLOCK) ON G.[IDTypeID] = C.[IDTypeID]
	WHERE 
		A.[RoleID] IN (3, 4) --Supplier association main role & Supplier association secondary role
	AND A.[IsActive] = 1 --Active
	AND A.[UserID] = @UserID;
END
GO
