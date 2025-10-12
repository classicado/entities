USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_Associations_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- exec GetBulkFileSubset_Associations_XMLV3 'MAAA0000490'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_Associations_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
  
          SELECT 
                                         msaso.MasterAssociationID AS AssociationID,
                                         msird.SupplierNumber as SupplierNumberRequestor,
                                         msirr.SupplierNumber as  SupplierNumberRequested,
                                         mdaso.Code AS AssociationTypeCode,
                                         --mdaso.Name AS AssociationTypeName, -- v2 2017-01-14
                                         mdasost.Code AS AssociationStatusTypeCode,
                                         --mdasost.Name AS AssociationStatusTypeName, -- v2 2017-01-14
                                                msaso.CreatedDate,
                                         msaso.EditDate

                           from MasterSupplierAssociation msaso   WITH (NOLOCK)
                           INNER JOIN  MDAssociation mdaso   WITH (NOLOCK)on mdaso.AssociationID = msaso.AssociationTypeID
                           INNER JOIN  MDAssociationStatus mdasost   WITH (NOLOCK) on mdasost.AssociationStatusID = msaso.AssociationStatusID
                           INNER JOIN MasterSupplierIdentification msirr   WITH (NOLOCK)
                           on msirr.MasterSupplierIdentificationID = msaso.MasterSupplierIdentificationIDRequested
                           INNER JOIN MasterSupplierIdentification msird   WITH (NOLOCK)
                           on msird.MasterSupplierIdentificationID = msaso.MasterSupplierIdentificationIDRequestor
                           AND (msaso.MasterSupplierIdentificationIDRequested= @MasterSupplierIdentificationID
                                  or msaso.MasterSupplierIdentificationIDRequestor = @MasterSupplierIdentificationID)
                                         FOR XML PATH('Association'), ROOT ('Associations'),  ELEMENTS XSINIL, type  

 ) as COL_XML
 
END

GO
