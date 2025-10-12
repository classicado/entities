USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterAccreditationDetailsBySupplierNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date: 2015-10-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: 
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterAccreditationDetailsBySupplierNumber]
    @MasterSupplierNumber varchar(50)
AS
SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

SELECT 
	 MA.MasterAccreditationID
    ,MDAB.[Name] [AccreditationBodyName]
	,CAST(MDAB.[AccreditationBodyID] as varchar(10)) [AccreditationBodyCode] 
    ,MDABParent.[Name] [AccreditationBodyParentName]
	,CAST(MDABParent.[AccreditationBodyID] as varchar(10)) [AccreditationBodyParentCode] 
	,MA.[AccreditationNumber]
	,MA.[RegistrationDate]
	,MA.[ExpiryDate]
	,MA.[Description]
	,MA.[IsVerified]
	,MDAS.[Name] [StatusName]
	,MDAS.[Code] [StatusCode]
	,CASE WHEN MA.IsVerified = 1 THEN 
		convert(varchar(30), MA.LastVerificationDate,126) 
	 WHEN MA.IsVerified = 0 THEN
		'1900-01-01T00:00:00' 
	 END AS LastVerificationDate
	,MA.[IsActive]
	,MA.[CreatedDate]
	,MA.[EditDate]
FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
INNER JOIN dbo.[LinkMasterSupplierAccreditation] LMSA WITH(NOLOCK) ON LMSA.[MasterSupplierIdentificationID] = MSI.[MasterSupplierIdentificationID]
INNER JOIN dbo.[MasterAccreditation] MA WITH(NOLOCK) ON MA.[MasterAccreditationID] = LMSA.[MasterAccreditationID]
INNER JOIN dbo.[MDAccreditationBody] MDAB WITH(NOLOCK) ON MDAB.[AccreditationBodyID] = MA.[AccreditationBodyID]
LEFT JOIN dbo.[MDAccreditationBody] MDABParent WITH(NOLOCK) ON MDABParent.[AccreditationBodyID] = MDAB.[ParentAccreditationBodyID]
INNER JOIN dbo.[MDAccreditationStatus] MDAS WITH(NOLOCK) ON MDAS.[AccreditationStatusID] = MA.[StatusID]
WHERE  
	MSI.[SupplierNumber] = @MasterSupplierNumber;


	SELECT * FROM MDAccreditationBody
GO
