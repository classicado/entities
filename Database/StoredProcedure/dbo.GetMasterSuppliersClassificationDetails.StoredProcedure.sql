USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSuppliersClassificationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2015-10-26
-- Description:	Get basic supplier indentification information
-- Usage:		EXEC dbo.[GetMasterSuppliersClassificationDetails] 9781
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSuppliersClassificationDetails] @MasterSupplierIdentificationID INT
AS
     BEGIN
         SET NOCOUNT ON;
         SELECT B.[MasterSupplierIdentificationID],
                C.[SupplierClassificationID],
                C.[SupplierSubClassificationID],
                C.[GovernmentTypeID],
                C.[IDTypeID],
                C.[IsListedOnStockExchange],
                C.[IsOwnedByNaturalSAPerson],
                CASE
                    WHEN COALESCE(G.[IDTypeID], 0) = 0
                    THEN
         (
             SELECT CASE
                        WHEN M.[Code] = '001'
                        THEN N.[SAIDNumber]
                        WHEN M.[Code] = '002'
                        THEN N.[ForeignIDNumber]
                        WHEN M.[Code] = '003'
                        THEN N.[ForeignPassportNumber]
                        WHEN M.[Code] = '004'
                        THEN N.[SACompanyNumber]
                        WHEN M.[Code] = '005'
                        THEN N.[ForeignCompanyRegistrationNumber]
                        WHEN M.[Code] = '006'
                        THEN N.[InternationalSecuritiesIdentificationNumber]
                        WHEN M.[Code] = '007'
                        THEN N.[SATrustRegistrationNumber]
                        WHEN M.[Code] = '008'
                        THEN N.[ForeignTrustRegistrationNumber]
                        WHEN M.[Code] = '009'
                        THEN N.[AccountingOfficerInternalIdentificationNumber]
                        WHEN ISNULL(M.[IDTypeID], 0) = 0
                        THEN CASE
                                 WHEN COALESCE(N.[ForeignIDNumber], '') = ''
                                 THEN COALESCE(N.[ForeignPassportNumber], '')
                                 ELSE COALESCE(N.[ForeignIDNumber], '')
                             END
                        WHEN M.[Code] = '011'
                        THEN N.[NonProfitOrganisationNumber]
                    END
             FROM [dbo].[MasterSupplierDetail] N WITH (NOLOCK)
                  LEFT JOIN [dbo].[MDIDType] M WITH (NOLOCK) ON M.[IDTypeID] = N.[IDTypeID]
             WHERE [MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
         )
                    ELSE CASE
                             WHEN G.[Code] = '001'
                             THEN C.[SAIDNumber]
                             WHEN G.[Code] = '002'
                             THEN C.[ForeignIDNumber]
                             WHEN G.[Code] = '003'
                             THEN C.[ForeignPassportNumber]
                             WHEN G.[Code] = '004'
                             THEN C.[SACompanyNumber]
                             WHEN G.[Code] = '005'
                             THEN C.[ForeignCompanyRegistrationNumber]
                             WHEN G.[Code] = '006'
                             THEN C.[InternationalSecuritiesIdentificationNumber]
                             WHEN G.[Code] = '007'
                             THEN C.[SATrustRegistrationNumber]
                             WHEN G.[Code] = '008'
                             THEN C.[ForeignTrustRegistrationNumber]
                             WHEN G.[Code] = '009'
                             THEN C.[AccountingOfficerInternalIdentificationNumber]
                             WHEN ISNULL(G.[IDTypeID], 0) = 0
                             THEN CASE
                                      WHEN COALESCE(C.[ForeignIDNumber], '') = ''
                                      THEN COALESCE(C.[ForeignPassportNumber], '')
                                      ELSE COALESCE(C.[ForeignIDNumber], '')
                                  END
                             WHEN G.[Code] = '011'
                             THEN C.[NonProfitOrganisationNumber]
                         END
                END [IdentificationNumber]
         FROM [dbo].[LinkMasterSupplierUser] A WITH (NOLOCK)
              INNER JOIN
         (
             SELECT [MasterSupplierIdentificationID],
                    [SupplierNumber]
             FROM [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
         ) B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
              INNER JOIN [dbo].[MasterSupplierDetail] C WITH (NOLOCK) ON C.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
              INNER JOIN [dbo].[MDIDType] G WITH (NOLOCK) ON G.[IDTypeID] = C.[IDTypeID]
         WHERE B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
     END;

GO
