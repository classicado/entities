USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterAccreditationBodyDetailsBySupplierNumber]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		
-- Create date: 
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: 
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterAccreditationBodyDetailsBySupplierNumber]
    @MasterSupplierNumber varchar(50)
AS
SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

SELECT 
	 CAST(MDAB.[AccreditationBodyID] as varchar(10)) [AccreditationBodyCode] 
FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
INNER JOIN dbo.[LinkMasterSupplierAccreditation] LMSA WITH(NOLOCK) ON LMSA.[MasterSupplierIdentificationID] = MSI.[MasterSupplierIdentificationID]
INNER JOIN dbo.[MasterAccreditation] MA WITH(NOLOCK) ON MA.[MasterAccreditationID] = LMSA.[MasterAccreditationID]
INNER JOIN dbo.[MDAccreditationBody] MDAB WITH(NOLOCK) ON MDAB.[AccreditationBodyID] = MA.[AccreditationBodyID]
LEFT JOIN dbo.[MDAccreditationBody] MDABParent WITH(NOLOCK) ON MDABParent.[AccreditationBodyID] = MDAB.[ParentAccreditationBodyID]
INNER JOIN dbo.[MDAccreditationStatus] MDAS WITH(NOLOCK) ON MDAS.[AccreditationStatusID] = MA.[StatusID]
WHERE  
	MSI.[SupplierNumber] = @MasterSupplierNumber;

GO
