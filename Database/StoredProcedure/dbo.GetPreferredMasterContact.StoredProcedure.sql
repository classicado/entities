USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetPreferredMasterContact]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- =============================================
CREATE PROCEDURE [dbo].[GetPreferredMasterContact]
    @SupplierIdentificationID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT DISTINCT
            MC.[MasterContactID] [ContactID]
           ,[IsPreferred]
           ,MC.[Name]
           ,MC.[Surname]
           ,MC.[EmailAddress]
           ,MC.[TelephoneNumber]
           ,MC.[CellphoneNumber]
           ,MC.[FaxNumber]
           ,MC.[ContactTypeID]
           --,mdct.[Name] [ContactType]
		   ,(SELECT STUFF(
		               (SELECT ',' + mdcontype.Code
						  FROM LinkMasterContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.MasterContactID = mc.MasterContactID
						 GROUP BY mdcontype.Code
						 ORDER BY mdcontype.Code
					   FOR XML PATH('')), 1, 1, ''))  commaSeparatedContactTypeId
		   ,(SELECT STUFF( (SELECT ',' + mdcontype.Name
						  FROM LinkMasterContactType mascontype
						  JOIN dbo.MDContactType mdcontype ON mdcontype.ContactTypeID = mascontype.ContactTypeID
						 WHERE mascontype.MasterContactID = MC.MasterContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactTypes
           ,ISNULL(mdit.[IDTypeID], 0) [IDTypeID]
           ,mdit.[Name] [IDType]
           ,MC.[SAIDNumber]
           ,MC.[ForeignIDNumber]
           ,MC.[ForeignPassportNumber]
           ,MC.[WorkPermit]
           ,MC.[PreferredCommunicationMethodID]
           ,ISNULL(MC.[PreferCellphone], 0) [PreferCellphone]
           ,ISNULL(MC.[PreferEmail], 0) [PreferEmail]
           ,ISNULL(MC.[PreferTelephone], 0) [PreferTelephone]
           ,ISNULL(MC.[PreferFax], 0) [PreferFax]
           ,ISNULL(MC.[PreferPostal], 0) [PreferPostal]
           ,ISNULL(MC.[PreferSMS], 0) [PreferSMS]
           ,MC.[TollFreeNumber]
           ,MC.[WebsiteAddress]
           ,MC.[CreatedUserID]
           ,MC.[CreatedDate]
           ,CONCAT(CD1.[Name], ' ', CD1.[Surname]) [CreatedBy]
           ,MC.[EditUserID]
           ,MC.[EditDate]
           ,MC.[MasterContactID]
           ,0 RequestContactID	
           ,LMSC.[MasterSupplierID] [SupplierIdentificationID]
           ,LMSC.[MasterSupplierID] [MasterSupplierIdentifactionID]
           ,'Master' [Source]
           ,IIF(MC.[IsActive] = 1, 'Active', 'InActive' ) [RequestState]
           ,0 [RequestID]
           ,ISNULL (MC.[CSDUser], 0) [CSDUser]
           ,ISNULL(LMCU.[UserID], 0) [UserID],
		   ISNULL(MC.FundingPartnerLegalName, '') AS FundingPartnerLegalName,
		   '1900-01-01 00:00:00' AS [SubmitDate]
        FROM [dbo].[MasterContact] MC WITH (NOLOCK)
		LEFT JOIN  [dbo].[LinkMasterContactType] LMCT WITH (NOLOCK) ON LMCT.MasterContactID = MC.MasterContactID
        INNER JOIN [dbo].[MDContactType] mdct WITH (NOLOCK) ON mdct.[ContactTypeID] = LMCT.[ContactTypeID]
		INNER JOIN [dbo].[LinkMasterSupplierContact] LMSC WITH (NOLOCK) ON LMSC.[MasterContactID] = MC.[MasterContactID]
																			AND LMSC.MasterSupplierID = @SupplierIdentificationID
		INNER JOIN [dbo].[ContactDetails] CD1 WITH (NOLOCK) ON CD1.[UserID] = MC.[CreatedUserID]
		LEFT JOIN LinkMasterContactUser LMCU WITH (NOLOCK) ON LMCU.[MasterContactID] = MC.[MasterContactID]
		LEFT JOIN [dbo].[MDIDType] mdit WITH (NOLOCK) ON mdit.[IDTypeID] = MC.[IDTypeID]
        WHERE
            MC.[IsPreferred] = 1;
    END
GO
