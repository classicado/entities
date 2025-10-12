USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_OwnershipNonNaturals_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- exec GetBulkFileSubset_OwnershipNonNaturals_XMLV3 'MAAA0000553'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_OwnershipNonNaturals_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
  
    SELECT
                           mon.MasterOwnershipNonNaturalID OwnershipNonNaturalID
						   ,mon.SupplierNumber
                           ,replace(mon.LegalName, char(11),' ') LegalName
                           ,replace(mon.TradingName, char(11),' ') TradingName
						   ,mon.SharesInterestPercentage
						   ,CASE WHEN mon.IsActive = 1 THEN 'true' WHEN mon.IsActive = 0 THEN 'false'END AS IsActive
						   ,mon.CreatedDate
						   ,mon.EditDate
					FROM [dbo].MasterOwnershipNonNatural mon
                     INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural lmon   WITH (NOLOCK) 
						ON  lmon.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
						 AND lmon.[MasterOwnershipNonNaturalID] = mon.[MasterOwnershipNonNaturalID]
					  FOR XML PATH('OwnershipNonNatural'), ROOT ('OwnershipNonNaturals'),  ELEMENTS XSINIL, type

 ) as COL_XML
 
END

GO
