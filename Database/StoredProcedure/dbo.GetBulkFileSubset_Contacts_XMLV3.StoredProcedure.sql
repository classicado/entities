USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_Contacts_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- exec GetBulkFileSubset_Contacts_XMLV3 'MAAA0000490'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_Contacts_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
  
  SELECT
                           mc.MasterContactID [ContactID]
                        --,mdct.[Code] [ContactTypeCode]
						,
								-- v2 2017-01-14
								(
									SELECT distinct mdc.Code as ContactTypeCode --mdc.Name 
									 FROM LinkMasterContactType lct
									 inner join MDContactType mdc on mdc.ContactTypeID=lct.ContactTypeID
									 WHERE lct.MasterContactID=mc.MasterContactID
									FOR XML PATH(''), ROOT ('ContactType'), ELEMENTS XSINIL, type 
								  ) as ContactTypes
                        --,mdct.[Name] [ContactTypeName]  -- v2 2017-01-14
                        ,CASE WHEN mc.[IsPreferred]= 1 THEN 'true'  WHEN mc.[IsPreferred]= 0 THEN 'false' END AS [IsPreferred]
                       --,CASE WHEN mc.[IsActive]= 0 THEN 'false' WHEN mc.[IsActive]= 1 THEN 'true' END AS IsActive  ----new 20160419
                        ,mc.[Name]
                        ,mc.[Surname]
                        ,mdit.[Code] [IdentificationTypeCode]
                        --,mdit.[Name] [IdentificationTypeName]  -- v2 2017-01-14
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
						,mc.TollFreeNumber -- v2 2017-01-14
						,mc.WebsiteAddress -- v2 2017-01-14
						,mc.FundingPartnerLegalName FundingPartnerLegalName  -- v2 2017-01-14 -- to be corrected when field is available
                        ,CASE WHEN mc.[CSDUser]= 1 THEN 'true' WHEN mc.[CSDUser]= 0 THEN 'false' END AS [CSDUser]
                        ,CASE WHEN mc.[IsActive]= 1 THEN 'true' WHEN mc.[IsActive]= 0 THEN 'false' END AS [IsActive]
						,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
						,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
						,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
                        ,mc.CreatedDate
                        ,mc.[EditDate]

                     FROM
                           [dbo].[MasterContact] mc WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierContact] lmsc  WITH (NOLOCK) ON  lmsc.[MasterSupplierID] = @MasterSupplierIdentificationID
                                                                                                                     AND lmsc.[MasterContactID] = mc.[MasterContactID]
                     --INNER JOIN [dbo].[MDContactType] mdct   WITH (NOLOCK) ON mdct.[ContactTypeID] = mc.[ContactTypeID] -- v2 2018-03-26
                     INNER JOIN [dbo].[MDIDType] mdit   WITH (NOLOCK) ON mdit.[IDTypeID] = mc.[IDTypeID]
                     WHERE   MC.IsPrivate=0 -- v2 2018-03-26
                     FOR XML PATH('Contact'), ROOT ('Contacts'),  ELEMENTS XSINIL, type

 ) as COL_XML
 
END

GO
