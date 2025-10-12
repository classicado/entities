USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierDetailsAssociation]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date: 2015-10-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [GetMasterSupplierDetailsAssociation] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierDetailsAssociation] 
    @MasterSupplierNumber varchar(50)
AS

SET NOCOUNT ON;
SET Transaction Isolation Level Read Uncommitted;

DECLARE @MasterId int 
SET @MasterId = (SELECT MasterSupplierIdentificationID FROM MasterSupplierIdentification WITH (NOLOCK) WHERE SupplierNumber = @MasterSupplierNumber)

SELECT 
MSA.MasterAssociationID,
MSI1.SupplierNumber[SupplierNumberRequestor],
MSI2.SupplierNumber[SupplierNumberRequested],
MDA.Code[AssociationTypeCode], 
MDA.Name[AssociationTypeName], 
'0' + CONVERT(VARCHAR, MDAS.AssociationStatusID) [AssociationStatusTypeCode],-- This will be replaced with MDAS.Code when it is added
MDAS.Name[AssociationStatusTypeName],
MSA.[CreatedDate], 
MSA.[EditDate]
FROM MasterSupplierAssociation MSA WITH (NOLOCK)
INNER JOIN MDAssociation MDA WITH (NOLOCK) ON MDA.AssociationID = MSA.AssociationTypeID
INNER JOIN MDAssociationStatus MDAS WITH (NOLOCK) ON MDAS.AssociationStatusID = MSA.AssociationStatusID 
LEFT JOIN MasterSupplierIdentification MSI1 WITH (NOLOCK) ON MSI1.MasterSupplierIdentificationID = MSA.MasterSupplierIdentificationIDRequestor  
LEFT JOIN MasterSupplierIdentification MSI2 WITH (NOLOCK) ON MSI2.MasterSupplierIdentificationID = MSA.MasterSupplierIdentificationIDRequested  
WHERE @MasterId IN (MSA.MasterSupplierIdentificationIDRequestor) OR 
@MasterId IN (MSA.MasterSupplierIdentificationIDRequested)

GO
