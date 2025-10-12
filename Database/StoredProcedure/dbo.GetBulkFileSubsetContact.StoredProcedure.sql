USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubsetContact]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:  
-- Description:	Get all details by MasterSupplierNumber
-- Example: EXEC [GetBulkFileSubsetContact] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileSubsetContact]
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
			,'FuturePlaceHolder' AS 'Field1'
			,'FuturePlaceHolder' AS 'Field2'
			,'FuturePlaceHolder' AS 'Field3'
			,Mastermc.[Code] AS [ContactTypeCode]
			,Mastermc.[Name] AS [ContactTypeName]
			,MC.[CellphoneNumber]
			,MC.[CreatedDate] 
			,MC.[CreatedDate] 'CreatedDate'
			,MC.[CSDUser]
			,MC.[EditDate] 
			,MC.[EditDate] 'EditDate'
			,MC.[EmailAddress]
			,MC.[FaxNumber]
			,MC.[ForeignIDNumber]
			,MC.[ForeignPassportNumber]
			,MC.[FundingPartnerLegalName]
			,MC.[IsActive]
			,MC.[IsPreferred]
			,MC.[Name]
			,MC.[PreferCellphone]
			,MC.[PreferEmail]
			,MC.[PreferFax]
			,MC.[PreferPostal]
			,MC.[PreferSMS]
			,MC.[PreferTelephone]
			,MC.[SAIDNumber]
			,MC.[Surname]
			,MC.[TelephoneNumber]
			,MC.[TollFreeNumber]
			,MC.[WebsiteAddress]
			,MC.[WorkPermit]
			,MC.MasterContactID 
			,MDIDT.[Code] AS [IdentificationTypeCode]
			,MDIDT.[Code]'IdentificationTypeCode'
			,MDIDT.[Name] AS [IdentificationTypeName]
 

		FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
		INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
		INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
		LEFT  JOIN dbo.LinkMasterContactType MCT WITH(NOLOCK) ON MCT.MasterContactID = MC.MasterContactID
		INNER JOIN dbo.[MDContactType] MDCT WITH(NOLOCK) ON MDCT.[ContactTypeID] = MCT.[ContactTypeID]
		INNER JOIN dbo.[MDIDType] MDIDT WITH(NOLOCK) ON MDIDT.[IDTypeID] = MC.[IDTypeID]
		OUTER APPLY
         (
                select top 1 mdct.Name, mdct.Code from LinkMasterContactType lct
                            inner join MDContactType mdct on mdct.ContactTypeID=lct.ContactTypeID
                            where lct.MasterContactID= mc.MasterContactID
                            order by mdct.Code desc
         ) Mastermc
		WHERE  
			MSI.[SupplierNumber] = @MasterSupplierNumber
			AND MC.IsPrivate = 0;
	END
GO
