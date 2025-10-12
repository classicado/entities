USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetPreferredRequestContact]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- =============================================
--============ Change History ============
-- Author:		Wickus Odendaal
-- Change date: 2015-08-31
-- Description:	Removed the order by statement
-- =============================================
CREATE PROCEDURE [dbo].[GetPreferredRequestContact]
    @SupplierIdentificationID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT DISTINCT
            RC.[RequestContactID] [ContactID]
           ,RC.[IsPreferred]
           ,RC.[Name]
           ,RC.[Surname]
           ,RC.[EmailAddress]
           ,RC.[TelephoneNumber]
           ,RC.[CellphoneNumber]
           ,RC.[FaxNumber]
           ,RC.[ContactTypeID]
           --,mdct.[Name] [ContactType]
		   ,(SELECT STUFF( 
		               (SELECT ',' + mdcontype.Code
						  FROM LinkRequestContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.RequestContactID = rc.RequestContactID
						 GROUP BY mdcontype.Code
						 ORDER BY mdcontype.Code
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactTypeId
		   ,(SELECT STUFF( (SELECT ',' + mdcontype.Name
						  FROM LinkRequestContactType reqcontype
						  JOIN dbo.MDContactType mdcontype ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.RequestContactID = RC.RequestContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactTypes
           ,ISNULL(mdit.[IDTypeID], 0) [IDTypeID]
           ,mdit.[Name] [IDType]
           ,RC.[SAIDNumber]
           ,RC.[ForeignIDNumber]
           ,RC.[ForeignPassportNumber]
           ,RC.[WorkPermit]
           ,RC.[PreferredCommunicationMethodID]
           ,ISNULL(RC.[PreferCellphone], 0) [PreferCellphone]
           ,ISNULL(RC.[PreferEmail], 0) [PreferEmail]
           ,ISNULL(RC.[PreferTelephone], 0) [PreferTelephone]
           ,ISNULL(RC.[PreferFax], 0) [PreferFax]
           ,ISNULL(RC.[PreferPostal], 0) [PreferPostal]
           ,ISNULL(RC.[PreferSMS], 0) [PreferSMS]
           ,RC.[TollFreeNumber]
           ,RC.[WebsiteAddress]
           ,RC.[CreatedUserID]
           ,RC.[CreatedDate]
           ,CONCAT(CD1.[Name], ' ', CD1.[Surname]) [CreatedBy]
           ,RC.[EditUserID]
           ,RC.[EditDate]
           ,ISNULL(RC.[MasterContactID], 0) [MasterContactID]
           ,RC.[RequestContactID]
           ,LRSC.[RequestSupplierIdentificationID] [SupplierIdentificationID]
           ,RSI.[MasterSupplierIdentificationID]
           ,'Request' [Source]
           ,mdrs.[Name] [RequestState]
           ,rd.[RequestID]
           ,RC.[CSDUser]
		   ,ISNULL(RC.[CSDUser], 0) [CSDUser]
           ,ISNULL(LRCU.[UserID], 0) [UserID]
		   ,ISNULL(RC.FundingPartnerLegalName, '') AS FundingPartnerLegalName
		   ,ISNULL(RC.[SubmitDate], '1900/01/01') [SubmitDate]
        FROM
            [dbo].[RequestContact] RC WITH (NOLOCK)
		 LEFT JOIN [dbo].[LinkRequestContactType] LRCT WITH (NOLOCK) ON LRCT.RequestContactID = RC.RequestContactID  
        INNER JOIN [dbo].[MDContactType] mdct WITH (NOLOCK) ON mdct.[ContactTypeID] = LRCT.[ContactTypeID]
        INNER JOIN [dbo].[LinkRequestSupplierContact] LRSC WITH (NOLOCK) ON LRSC.[RequestContactID] = RC.[RequestContactID]
        INNER JOIN [dbo].[RequestSupplierIdentification] RSI WITH (NOLOCK) ON RSI.[RequestSupplierIdentificationID] = LRSC.[RequestSupplierIdentificationID]
                                                             AND RSI.[RequestSupplierIdentificationID] = @SupplierIdentificationID
        INNER JOIN [dbo].[LinkRequestContact] lrc WITH (NOLOCK) ON lrc.[RequestContactID] = rc.[RequestContactID]
        INNER JOIN [dbo].[RequestDetail] rd WITH (NOLOCK) ON rd.[RequestDetailID] = lrc.[RequestDetailID]
        INNER JOIN [dbo].[MDRequestState] mdrs WITH (NOLOCK) ON mdrs.[RequestStateID] = rd.[RequestStateID]
        INNER JOIN [dbo].[ContactDetails] CD1 WITH (NOLOCK) ON CD1.[UserID] = RC.[CreatedUserID]
        LEFT JOIN [dbo].[MDIDType] mdit WITH (NOLOCK) ON mdit.[IDTypeID] = RC.[IDTypeID]
        LEFT JOIN [dbo].[LinkRequestContactUser] LRCU WITH (NOLOCK) ON LRCU.[RequestContactID] = RC.[RequestContactID]
        WHERE
            RC.[IsPreferred] = 1;
    END
GO
