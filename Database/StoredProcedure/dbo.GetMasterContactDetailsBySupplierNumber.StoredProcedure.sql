USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterContactDetailsBySupplierNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date: 2015-10-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [GetMasterContactDetailsBySupplierNumber] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterContactDetailsBySupplierNumber]
    @MasterSupplierNumber varchar(50)
AS
SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

SELECT 
	MC.MasterContactID 
   ,Mastermc.[Code] AS [ContactTypeCode]
   ,Mastermc.[Name] AS [ContactTypeName]
   ,MC.[IsPreferred]
   ,MC.[Name]
   ,MC.[Surname]
   ,MDIDT.[Code] AS [IdentificationTypeCode]
   ,MDIDT.[Name] AS [IdentificationTypeName]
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
   ,MC.[CSDUser]
   ,MC.[IsActive]
   ,MC.[CreatedDate] 
   ,MC.[EditDate] 
FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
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
GO
