USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OOSGetMasterContactDetailsBySupplierNumberV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JEMAINE SHEZI
-- Create date: 2017-03-29
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [OOSGetMasterContactDetailsBySupplierNumberV2] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[OOSGetMasterContactDetailsBySupplierNumberV2]
    @MasterSupplierNumber varchar(50)
AS
    BEGIN
		SET NOCOUNT ON;
			SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
		SELECT DISTINCT
			MC.MasterContactID'ContactID'
			,(SELECT STUFF( (SELECT ',' + mdcontype.Code
						  FROM LinkMasterContactType mascontype
						  JOIN dbo.MDContactType mdcontype ON mdcontype.ContactTypeID = mascontype.ContactTypeID
						 WHERE mascontype.MasterContactID = MC.MasterContactID
						 GROUP BY mdcontype.Code
						 ORDER BY mdcontype.Code
					   FOR XML PATH('')), 1, 1, '')) 'ContactTypeCode'
			,MC.[IsPreferred]
			,MC.[Name]
			,MC.[Surname]
			,MDIDT.[Code]'IdentificationTypeCode'
			,MC.[SAIDNumber]
			,MC.[ForeignIDNumber]
			,MC.[ForeignPassportNumber]
			,MC.[WorkPermit]
			,MC.[PreferCellphone]
			,MC.[PreferEmail]
			,MC.[PreferFax]
			,MC.[PreferPostal]
			,MC.[PreferSMS]
			,MC.[PreferTelephone]
			,MC.[EmailAddress]
			,MC.[CellphoneNumber]
			,MC.[FaxNumber]
			,MC.[TelephoneNumber]
			,MC.[TollFreeNumber]
			,MC.[WebsiteAddress]
			,MC.[FundingPartnerLegalName]
			,MC.[CSDUser]
			,MC.[IsActive]
			,'FuturePlaceHolder' AS 'Field1'
			,'FuturePlaceHolder' AS 'Field2'
			,'FuturePlaceHolder' AS 'Field3'
			,MC.[CreatedDate] 'CreatedDate'
			,MC.[EditDate] 'EditDate'
		FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
		INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
		INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
		LEFT  JOIN dbo.LinkMasterContactType MCT WITH(NOLOCK) ON MCT.MasterContactID = MC.MasterContactID
		INNER JOIN dbo.[MDContactType] MDCT WITH(NOLOCK) ON MDCT.[ContactTypeID] = MCT.[ContactTypeID]
		INNER JOIN dbo.[MDIDType] MDIDT WITH(NOLOCK) ON MDIDT.[IDTypeID] = MC.[IDTypeID]
		WHERE  
			MSI.[SupplierNumber] = @MasterSupplierNumber
			AND MC.IsPrivate = 0;
	END
GO
