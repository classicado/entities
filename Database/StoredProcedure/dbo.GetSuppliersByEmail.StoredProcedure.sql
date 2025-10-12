USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSuppliersByEmail]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-03-04
-- Description:	Get All Suppliers
-- Usage:		EXEC dbo.[GetSuppliers] 3
-- =============================================
CREATE PROCEDURE [dbo].[GetSuppliersByEmail] 
	@Email varchar(500)
AS
BEGIN
    SET NOCOUNT ON;

	Declare @UserID int = (select top 1 UserId from ContactDetails where Email = @Email )

	CREATE TABLE #SupplierRequest
	(
		[RequestID] Int Not null,
		[SupplierType] Varchar(100) COLLATE DATABASE_DEFAULT,
		[SupplierIdentificationID] Int not null,
		[RequestSupplierIdentificationID] int not null,
		[MasterSupplierIdentificationID] int not null,
		[SupplierRequestNumber] varchar(50) COLLATE DATABASE_DEFAULT,
		[SupplierNumber] varchar(50) COLLATE DATABASE_DEFAULT,
		[SecurityCode] varchar(500) COLLATE DATABASE_DEFAULT,
		[Status] varchar(500) COLLATE DATABASE_DEFAULT,
		[LegalName] varchar(500) COLLATE DATABASE_DEFAULT,
		[TradingName] varchar(500) COLLATE DATABASE_DEFAULT,
		[IDType] varchar(500) COLLATE DATABASE_DEFAULT,
		[IDNUmber] varchar(500) COLLATE DATABASE_DEFAULT,

	)

	--Get Requests linked directly to user
	INSERT INTO #SupplierRequest
	SELECT
		B.[RequestID]
		,'REQUEST' [SupplierType]
		,B.[RequestSupplierIdentificationID] [SupplierIdentificationID]
		,A.[RequestSupplierIdentificationID]
		,A.[MasterSupplierIdentificationID]		   
		,COALESCE(A.[SupplierRequestNumber], 'N/A') [SupplierRequestNumber]
		,COALESCE(A.[SupplierNumber], 'N/A') [SupplierNumber]
		,'' [SecurityCode]
		,COALESCE(F.[Name], '') [Status]
		,CASE WHEN COALESCE(C.[LegalName], '') = ''
				THEN (SELECT
					[LegalName]
					FROM
					[dbo].[MasterSupplierDetail] WITH(NOLOCK)
					WHERE
					[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
					)
				ELSE C.[LegalName]
		END [LegalName]
		,CASE WHEN COALESCE(C.[TradingName], '') = ''
			THEN (SELECT
				[TradingName]
				FROM
				[dbo].[MasterSupplierDetail] WITH(NOLOCK)
				WHERE
				[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
				)
			ELSE C.[TradingName]
		END [TradingName]
		,CASE WHEN COALESCE(C.[LegalName], '') = ''
				THEN (SELECT
					CASE WHEN K.IDTypeID = 10
							THEN ''
							ELSE CASE WHEN COALESCE(L.[Name], '') = ''
									THEN CASE WHEN COALESCE(K.[ForeignIDNumber], '') = ''
											THEN 'ForeignPassportNumber'
											ELSE 'ForeignIDNumber'
										END
									ELSE L.[Name]	
								END							  							
					END [IDType]
					FROM
					[dbo].[MasterSupplierDetail] K WITH(NOLOCK)
					LEFT JOIN [dbo].[MDIDType] L WITH (NOLOCK) ON L.[IDTypeID] = K.[IDTypeID]
					WHERE
					[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
					)
				ELSE CASE WHEN C.IDTypeID = 10
									THEN ''
									ELSE CASE WHEN COALESCE(G.[Name], '') = ''
										THEN  CASE WHEN COALESCE(C.[ForeignIDNumber], '') = ''
													THEN 'ForeignPassportNumber'
													ELSE 'ForeignIDNumber'
											END
										ELSE G.[Name]
					END 				 
			END
		END [IDType]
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
							WHEN M.[IDTypeID] = 11
							THEN N.[NonProfitOrganisationNumber]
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
						WHEN G.[IDTypeID] = 11
					     THEN C.[NonProfitOrganisationNumber]
						WHEN ISNULL(G.[IDTypeID], 0) = 0
						THEN CASE WHEN COALESCE(C.[ForeignIDNumber], '') = ''
									THEN COALESCE(C.[ForeignPassportNumber],
												'')
									ELSE COALESCE(C.[ForeignIDNumber], '')
							END
					END
		END [IDNUmber]
	FROM
		dbo.[RequestSupplierIdentification] A WITH (NOLOCK)
	INNER JOIN dbo.[LinkRequestSupplier] B WITH (NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
	INNER JOIN dbo.[Request] D WITH (NOLOCK) ON D.[RequestID] = B.[RequestID]
	INNER JOIN dbo.[MDRequestState] F WITH (NOLOCK) ON F.[RequestStateID] = D.[RequestStateID]
														AND F.[Name] <> 'Closed'
	INNER JOIN [dbo].[LinkRequestSupplierUser] H WITH (NOLOCK) ON H.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
															AND H.[UserID] = @UserID
															AND H.IsActive = 1
	LEFT JOIN [dbo].[RequestSupplierDetail] C WITH (NOLOCK) ON C.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
	LEFT JOIN [dbo].[MDIDType] G WITH (NOLOCK) ON G.[IDTypeID] = C.[IDTypeID]

	--Get Requests linked to user via a master
	INSERT INTO #SupplierRequest
	SELECT
		B.[RequestID]
		,'REQUEST' [SupplierType]
		,B.[RequestSupplierIdentificationID] [SupplierIdentificationID]
		,A.[RequestSupplierIdentificationID]
		,A.[MasterSupplierIdentificationID]		   
		,COALESCE(A.[SupplierRequestNumber], 'N/A') [SupplierRequestNumber]
		,COALESCE(A.[SupplierNumber], 'N/A') [SupplierNumber]
		,'' [SecurityCode]
		,COALESCE(F.[Name], '') [Status]
		,CASE WHEN COALESCE(C.[LegalName], '') = ''
				THEN (SELECT
					[LegalName]
					FROM
					[dbo].[MasterSupplierDetail] WITH(NOLOCK)
					WHERE
					[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
					)
				ELSE C.[LegalName]
		END [LegalName]
		,CASE WHEN COALESCE(C.[TradingName], '') = ''
			THEN (SELECT
				[TradingName]
				FROM
				[dbo].[MasterSupplierDetail] WITH(NOLOCK)
				WHERE
				[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
				)
			ELSE C.[TradingName]
		END [TradingName]
		,CASE WHEN COALESCE(C.[LegalName], '') = ''
				THEN (SELECT
					CASE WHEN K.IDTypeID = 10
							THEN ''
							ELSE CASE WHEN COALESCE(L.[Name], '') = ''
									THEN CASE WHEN COALESCE(K.[ForeignIDNumber], '') = ''
											THEN 'ForeignPassportNumber'
											ELSE 'ForeignIDNumber'
										END
									ELSE L.[Name]	
								END							  							
					END [IDType]
					FROM
					[dbo].[MasterSupplierDetail] K WITH(NOLOCK)
					LEFT JOIN [dbo].[MDIDType] L WITH (NOLOCK) ON L.[IDTypeID] = K.[IDTypeID]
					WHERE
					[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
					)
				ELSE CASE WHEN C.IDTypeID = 10
									THEN ''
									ELSE CASE WHEN COALESCE(G.[Name], '') = ''
										THEN  CASE WHEN COALESCE(C.[ForeignIDNumber], '') = ''
													THEN 'ForeignPassportNumber'
													ELSE 'ForeignIDNumber'
											END
										ELSE G.[Name]
					END 				 
			END
		END [IDType]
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
							WHEN M.[IDTypeID] = 11
							THEN N.[NonProfitOrganisationNumber]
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
						WHEN G.[IDTypeID] = 11
						THEN C.[NonProfitOrganisationNumber]
						WHEN ISNULL(G.[IDTypeID], 0) = 0
						THEN CASE WHEN COALESCE(C.[ForeignIDNumber], '') = ''
									THEN COALESCE(C.[ForeignPassportNumber],
												'')
									ELSE COALESCE(C.[ForeignIDNumber], '')
							END
					END
		END [IDNUmber]
	FROM
		dbo.[RequestSupplierIdentification] A WITH (NOLOCK)
	INNER JOIN dbo.[LinkRequestSupplier] B WITH (NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
	INNER JOIN dbo.[Request] D WITH (NOLOCK) ON D.[RequestID] = B.[RequestID]
	INNER JOIN dbo.[MDRequestState] F WITH (NOLOCK) ON F.[RequestStateID] = D.[RequestStateID]
													  AND F.[Name] <> 'Closed'
	INNER JOIN LinkMasterSupplierUser I WITH(NOLOCK)
		ON I.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
		AND I.UserID = @UserID
		AND I.IsActive = 1
	INNER JOIN MasterSupplierIdentification MSI with(nolock)
		ON MSI.MasterSupplierIdentificationID = I.MasterSupplierIdentificationID
	INNER JOIN MDSupplierState SS  WITH(NOLOCK)
		ON SS.SupplierStateID = MSI.SupplierStateID
		AND SS.EventCode <> 'STATE_DELETED'
	LEFT JOIN [dbo].[RequestSupplierDetail] C WITH (NOLOCK) ON C.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
	LEFT JOIN [dbo].[MDIDType] G WITH (NOLOCK) ON G.[IDTypeID] = C.[IDTypeID]
	WHERE
		A.SupplierNumber NOT IN (SELECT SupplierNumber FROM #SupplierRequest)

	--Get Master Records
	INSERT INTO #SupplierRequest
	SELECT
		0 [RequestID]
		,'MASTER' [SupplierType]
		,A.[MasterSupplierIdentificationID] [SupplierIdentificationID]
		,0 [RequestSupplierIdentificationID]
		,A.[MasterSupplierIdentificationID]
		,'N/A' [SupplierRequestNumber]
		,A.[SupplierNumber]
		,CAST(a.SupplierRegistrationSecurityNumber AS varchar(100))  [SecurityCode]
		,CASE WHEN A.IsActive = 1 THEN 'Active'
				ELSE 'Inactive'
		END [Status]
		,COALESCE(B.[LegalName], '') [LegalName]
		,COALESCE(B.[TradingName], '') [TradingName]
		,CASE WHEN B.IDTypeID = 10
				THEN ''
				ELSE CASE WHEN COALESCE(D.[Name], '') = ''
						THEN CASE WHEN COALESCE(B.[ForeignIDNumber], '') = ''
									THEN 'ForeignPassportNumber'
									ELSE 'ForeignIDNumber'
							END
						ELSE D.[Name]
					END
		END [IDType]
		,CASE WHEN D.[IDTypeID] = 1 THEN B.[SAIDNumber]
				WHEN D.[IDTypeID] = 2 THEN B.[ForeignIDNumber]
				WHEN D.[IDTypeID] = 1 THEN B.[SAIDNumber]
				WHEN D.[IDTypeID] = 2 THEN B.[ForeignIDNumber]
				WHEN D.[IDTypeID] = 3 THEN B.[ForeignPassportNumber]
				WHEN D.[IDTypeID] = 4 THEN B.[SACompanyNumber]
				WHEN D.[IDTypeID] = 5
				THEN B.[ForeignCompanyRegistrationNumber]
				WHEN D.[IDTypeID] = 6
				THEN B.[InternationalSecuritiesIdentificationNumber]
				WHEN D.[IDTypeID] = 7 THEN B.[SATrustRegistrationNumber]
				WHEN D.[IDTypeID] = 8 THEN B.[ForeignTrustRegistrationNumber]
				WHEN D.[IDTypeID] = 9
				THEN B.[AccountingOfficerInternalIdentificationNumber]
				WHEN D.[IDTypeID] = 11
				THEN B.[NonProfitOrganisationNumber]
				WHEN ISNULL(D.[IDTypeID], 0) = 0
				THEN CASE WHEN COALESCE(B.[ForeignIDNumber], '') = ''
						THEN COALESCE(B.[ForeignPassportNumber], '')
						ELSE COALESCE(B.[ForeignIDNumber], '')
					END
		END [IDNUmber]
	FROM
		dbo.[MasterSupplierIdentification] A WITH (NOLOCK)
	INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
	INNER JOIN [dbo].[LinkMasterSupplierUser] C WITH (NOLOCK) ON C.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
															AND C.[UserID] = @UserID
															AND C.IsActive = 1
	INNER JOIN MDSupplierState SS  WITH(NOLOCK)
		ON SS.SupplierStateID = A.SupplierStateID
		AND SS.EventCode <> 'STATE_DELETED'
	LEFT JOIN [dbo].[MDIDType] D WITH (NOLOCK) ON D.[IDTypeID] = B.[IDTypeID]
	WHERE
		A.SupplierNumber NOT IN (SELECT SupplierNumber FROM #SupplierRequest)

	--Get all data
	SELECT * FROM #SupplierRequest
	WHERE SupplierType = 'MASTER'
	
	--Drop temp table
	DROP TABLE #SupplierRequest
END
GO
