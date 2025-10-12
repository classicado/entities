USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOSupplierContact]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-06-25
-- Description:	OCPO BI - View of supplier contacts
-- =============================================

CREATE VIEW [dbo].[vOCPOSupplierContact]
AS
	
	 SELECT --top 10
                           mc.MasterContactID [ContactID]
						,(
								SELECT SUBSTRING((
													select '; ' + mdc.Code AS [text()] 
													FROM LinkMasterContactType lct
													inner join MDContactType mdc on mdc.ContactTypeID=lct.ContactTypeID
													WHERE lct.MasterContactID=mc.MasterContactID
													FOR XML PATH('')) , 3, 8000)
							) ContactTypes
                        ,CASE WHEN mc.[IsPreferred]= 1 THEN 'true'  WHEN mc.[IsPreferred]= 0 THEN 'false' END AS [IsPreferred]
                        ,mc.[Name]
                        ,mc.[Surname]
                        ,mdit.[Code] [IdentificationTypeCode]
                        ,mc.[SAIDNumber]
                        ,mc.[ForeignIDNumber]
                        ,mc.[ForeignPassportNumber]
                        ,mc.[WorkPermit] as [WorkPermitNumber]
                        ,CASE WHEN mc.[PreferCellphone]= 1 THEN 'true' WHEN mc.[PreferCellphone]= 0 THEN 'false' END AS [PreferCellphone]
                        ,CASE WHEN mc.[PreferEmail]= 1 THEN 'true' WHEN mc.[PreferEmail]= 0 THEN 'false' END AS [PreferEmail]
                        ,CASE WHEN mc.[PreferFax]= 1 THEN 'true' WHEN mc.[PreferFax]= 0 THEN 'false' END AS [PreferFax]
                        ,CASE WHEN mc.[PreferPostal]= 1 THEN 'true' WHEN mc.[PreferPostal]= 0 THEN 'false' END AS [PreferPostal]
                        ,CASE WHEN mc.[PreferSMS]= 1 THEN 'true'  WHEN mc.[PreferSMS]= 0 THEN 'false' END AS [PreferSMS]
                        ,CASE WHEN mc.[PreferTelephone]= 1 THEN 'true' WHEN mc.[PreferTelephone]= 0 THEN 'false' END AS [PreferTelephone]
                        ,mc.[EmailAddress]
                        ,mc.[CellphoneNumber]
                        ,mc.[FaxNumber]
                        ,mc.[TelephoneNumber]
						,mc.TollFreeNumber 
						,mc.WebsiteAddress 
						,mc.FundingPartnerLegalName FundingPartnerLegalName 
                        ,CASE WHEN mc.[CSDUser]= 1 THEN 'true' WHEN mc.[CSDUser]= 0 THEN 'false' END AS [CSDUser]
                        ,CASE WHEN mc.[IsActive]= 1 THEN 'true' WHEN mc.[IsActive]= 0 THEN 'false' END AS [IsActive]
						,'FuturePlaceHolder' [Field1] 
						,'FuturePlaceHolder' [Field2] 
						,'FuturePlaceHolder' [Field3] 
                        ,mc.CreatedDate
                        ,mc.[EditDate]

                     FROM
                           [dbo].[MasterContact] mc WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierContact] lmsc  WITH (NOLOCK) ON lmsc.[MasterContactID] = mc.[MasterContactID]
					 INNER JOIN MasterSupplierDetail MSD ON MSD.MasterSupplierIdentificationID=LMSC.MasterSupplierID
					 INNER JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID=MSD.MasterSupplierIdentificationID
                     INNER JOIN [dbo].[MDIDType] mdit   WITH (NOLOCK) ON mdit.[IDTypeID] = mc.[IDTypeID]
                     WHERE  MC.IsPrivate=0 

GO
