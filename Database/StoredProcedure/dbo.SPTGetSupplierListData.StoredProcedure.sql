USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetSupplierListData]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-12-14
-- Description:	Get Suppliers data for support reasons
-- Usage:		EXEC dbo.[SPTGetSupplierListData]
-- =============================================
CREATE PROCEDURE [dbo].[SPTGetSupplierListData]
	 @Name VARCHAR(500) = NULL
	,@IDNumber VARCHAR(50) = NULL
	,@CompanyNumber VARCHAR(50) = NULL
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	DECLARE @SQL VARCHAR(MAX);

	-- Master
	SET @SQL = '
	SELECT
		 D.[SupplierNumber]
		,A.[LegalName]
		,A.[TradingName]
		,CASE WHEN COALESCE(A.[IDTypeID], 0) = 0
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
								THEN CASE WHEN COALESCE(N.[ForeignIDNumber], '''') = ''''
										THEN COALESCE(N.[ForeignPassportNumber],'''')
										ELSE COALESCE(N.[ForeignIDNumber], '''')
									END
						END
						FROM
						[dbo].[MasterSupplierDetail] N WITH(NOLOCK)
						LEFT JOIN [dbo].[MDIDType] M WITH (NOLOCK) ON M.[IDTypeID] = N.[IDTypeID]
						WHERE
						[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						)
					ELSE CASE 
							WHEN A.[IDTypeID] = 1 THEN A.[SAIDNumber]
							WHEN A.[IDTypeID] = 2 THEN A.[ForeignIDNumber]
							WHEN A.[IDTypeID] = 3
							THEN A.[ForeignPassportNumber]
							WHEN A.[IDTypeID] = 4 THEN A.[SACompanyNumber]
							WHEN A.[IDTypeID] = 5
							THEN A.[ForeignCompanyRegistrationNumber]
							WHEN A.[IDTypeID] = 6
							THEN A.[InternationalSecuritiesIdentificationNumber]
							WHEN A.[IDTypeID] = 7
							THEN A.[SATrustRegistrationNumber]
							WHEN A.[IDTypeID] = 8
							THEN A.[ForeignTrustRegistrationNumber]
							WHEN A.[IDTypeID] = 9
							THEN A.[AccountingOfficerInternalIdentificationNumber]
							WHEN ISNULL(A.[IDTypeID], 0) = 0
							THEN CASE WHEN COALESCE(A.[ForeignIDNumber], '''') = ''''
										THEN COALESCE(A.[ForeignPassportNumber],'''')
										ELSE COALESCE(A.[ForeignIDNumber], '''')
								END
						END
			END [CompanyNumber]
	FROM
		[dbo].[MasterSupplierDetail] A
	INNER JOIN [dbo].[MasterSupplierIdentification] D ON D.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	WHERE '
	IF (@Name) IS NOT NULL
	SET @SQL = @SQL+ '
		(A.[LegalName] LIKE ''%' + @Name + '%'' OR A.[TradingName] LIKE ''%' + @Name + '%'')'
	IF (@IDNumber) IS NOT NULL
	SET @SQL = @SQL+ '
		(A.[SAIDNumber] LIKE ''%' + @IDNumber + '%'' OR
		 A.[ForeignIDNumber] LIKE ''%' + @IDNumber + '%'' OR
		 A.[ForeignPassportNumber] LIKE ''%' + @IDNumber + '%'' OR
		 A.[WorkPermitNumber] LIKE ''%' + @IDNumber + '%'')'
	IF (@CompanyNumber) IS NOT NULL
	SET @SQL = @SQL+ '
		(A.[SACompanyNumber] LIKE ''%' + @CompanyNumber + '%'' OR
		 A.[ForeignCompanyRegistrationNumber]  LIKE ''%' + @CompanyNumber + '%'' OR
		 A.[InternationalSecuritiesIdentificationNumber]  LIKE ''%' + @CompanyNumber + '%'' OR
		 A.[SATrustRegistrationNumber]  LIKE ''%' + @CompanyNumber + '%'' OR
		 A.[ForeignTrustRegistrationNumber]  LIKE ''%' + @CompanyNumber + '%'' OR
		 A.[AccountingOfficerInternalIdentificationNumber] LIKE ''%' + @CompanyNumber + '%'') ';

	-- Request
	SET @SQL = @SQL + '
		
		UNION

		SELECT
		 B.[SupplierRequestNumber]
		,C.[LegalName]
		,C.[TradingName]
		,CASE WHEN COALESCE(C.[IDTypeID], 0) = 0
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
								THEN CASE WHEN COALESCE(N.[ForeignIDNumber], '''') = ''''
										THEN COALESCE(N.[ForeignPassportNumber],'''')
										ELSE COALESCE(N.[ForeignIDNumber], '''')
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
							THEN CASE WHEN COALESCE(C.[ForeignIDNumber], '''') = ''''
										THEN COALESCE(C.[ForeignPassportNumber],'''')
										ELSE COALESCE(C.[ForeignIDNumber], '''')
								END
						END
			END [CompanyNumber]
		FROM [dbo].[LinkRequestSupplierUser] A WITH(NOLOCK)
		INNER JOIN [dbo].[RequestSupplierIdentification] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID] AND [MasterSupplierIdentificationID] = 0
		INNER JOIN [dbo].[RequestSupplierDetail] C WITH(NOLOCK) ON C.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
		INNER JOIN [dbo].[MDIDType] G WITH (NOLOCK) ON G.[IDTypeID] = C.[IDTypeID]
		WHERE '
	IF (@Name) IS NOT NULL
	SET @SQL = @SQL+ '
		(C.[LegalName] LIKE ''%' + @Name + '%'' OR C.[TradingName] LIKE ''%' + @Name + '%'');'
	IF (@IDNumber) IS NOT NULL
	SET @SQL = @SQL+ '
		(C.[SAIDNumber] LIKE ''%' + @IDNumber + '%'' OR
		 C.[ForeignIDNumber] LIKE ''%' + @IDNumber + '%'' OR
		 C.[ForeignPassportNumber] LIKE ''%' + @IDNumber + '%'' OR
		 C.[WorkPermitNumber] LIKE ''%' + @IDNumber + '%'');'
	IF (@CompanyNumber) IS NOT NULL
	SET @SQL = @SQL+ '
		(C.[SACompanyNumber] LIKE ''%' + @CompanyNumber + '%'' OR
		 C.[ForeignCompanyRegistrationNumber]  LIKE ''%' + @CompanyNumber + '%'' OR
		 C.[InternationalSecuritiesIdentificationNumber]  LIKE ''%' + @CompanyNumber + '%'' OR
		 C.[SATrustRegistrationNumber]  LIKE ''%' + @CompanyNumber + '%'' OR
		 C.[ForeignTrustRegistrationNumber]  LIKE ''%' + @CompanyNumber + '%'' OR
		 C.[AccountingOfficerInternalIdentificationNumber] LIKE ''%' + @CompanyNumber + '%'');';

	--PRINT @SQL
	EXEC (@SQL);
END
GO
