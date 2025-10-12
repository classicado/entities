USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSuppliersSubcontractorBidOffice]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Gets a list of suppliers for a user that has a bid office contact. Used for subcontractor search to send notifications from.
-- =============================================
CREATE PROCEDURE [dbo].[GetSuppliersSubcontractorBidOffice]
(
	@UserID INT
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	
	SELECT
		A.[MasterSupplierIdentificationID]
		,A.[SupplierNumber]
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
		END [IDNUmber],
		CASE WHEN MCX.MasterSupplierID IS NOT NULL
			THEN Cast(1 AS Bit)
		ELSE Cast(0 AS Bit)
		END [HasBidContact],
		MCX.Name AS [BidContactName],
		MCX.Surname AS [BidContactSurname],
		MCX.EmailAddress AS [BidContactEmail]
	FROM
		dbo.[MasterSupplierIdentification] A WITH (NOLOCK)
		INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) 
			ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
		INNER JOIN [dbo].[LinkMasterSupplierUser] C WITH (NOLOCK) 
			ON C.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
			AND C.[UserID] = @UserID
			AND C.IsActive = 1
		INNER JOIN MDSupplierState SS  WITH(NOLOCK)
			ON SS.SupplierStateID = A.SupplierStateID
			AND SS.EventCode <> 'STATE_DELETED'
		LEFT JOIN [dbo].[MDIDType] D WITH (NOLOCK) 
			ON D.[IDTypeID] = B.[IDTypeID]
		LEFT JOIN (
			SELECT
				LMC.MasterSupplierID,
				LMC.MasterContactID,
				MC.Name,
				MC.Surname,
				MC.EmailAddress
			FROM
				 LinkMasterSupplierContact LMC
				INNER JOIN MasterContact MC
						ON MC.MasterContactID = LMC.MasterContactID
                LEFT JOIN LinkMasterContactType MCT 
				        ON MCT.MasterContactID = MC.MasterContactID
				INNER JOIN MDContactType CT 
				        ON CT.ContactTypeID = MCT.ContactTypeID
			WHERE
				 CT.EventCode = 'TYPE_BID_OFFICE'
		) MCX
		ON MCX.MasterSupplierID = A.MasterSupplierIdentificationID

END

GO
